terraform {
  required_version = ">= 1.7.0, < 2.0.0"
  required_providers {
    azurerm = { source = "hashicorp/azurerm", version = "4.67.0" }
  }
}
provider "azurerm" {
  features {}
  subscription_id                 = var.subscription_id
  resource_provider_registrations = "none"
}
variable "subscription_id" {
  type = string
  validation {
    condition     = can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", var.subscription_id))
    error_message = "Supply an explicit subscription UUID."
  }
}

variable "name" {
  type    = string
  default = "atlas-appgw"
}
variable "resource_group_name" { type = string }
variable "location" {
  type    = string
  default = "eastus2"
}
variable "subnet_id" {
  type        = string
  description = "Existing dedicated Application Gateway subnet."
}
variable "public_ip_id" {
  type        = string
  description = "Approved existing Standard static public IP in the gateway region."
}
variable "identity_id" {
  type        = string
  description = "Existing user-assigned managed identity with scoped Key Vault secret access."
}
variable "certificate_secret_id" {
  type        = string
  description = "Versionless Key Vault certificate secret URI; reference only, not PFX content."
  validation {
    condition     = can(regex("^https://[a-zA-Z0-9-]+[.]vault[.]azure[.]net/secrets/[a-zA-Z0-9-]+$", var.certificate_secret_id))
    error_message = "Use an approved versionless Azure Key Vault secret URI."
  }
}
variable "frontend_hostname" {
  type = string
  validation {
    condition     = can(regex("^[a-zA-Z0-9-]+([.][a-zA-Z0-9-]+)+$", var.frontend_hostname))
    error_message = "Use an exact DNS hostname, not a wildcard."
  }
}
variable "backend_fqdns" {
  type = set(string)
  validation {
    condition     = length(var.backend_fqdns) >= 1 && length(var.backend_fqdns) <= 10 && alltrue([for host in var.backend_fqdns : can(regex("^[a-zA-Z0-9-]+([.][a-zA-Z0-9-]+)+$", host))])
    error_message = "Use 1-10 exact approved backend DNS names."
  }
}
variable "acknowledge_public_frontend" {
  type        = bool
  description = "Explicit approval for the public HTTPS listener."
  validation {
    condition     = var.acknowledge_public_frontend
    error_message = "Public ingress requires explicit acknowledgement."
  }
}
resource "azurerm_web_application_firewall_policy" "waf" {
  name                = "${var.name}-waf"
  resource_group_name = var.resource_group_name
  location            = var.location
  policy_settings {
    enabled            = true
    mode               = "Prevention"
    request_body_check = true
  }
  managed_rules {
    managed_rule_set {
      type    = "OWASP"
      version = "3.2"
    }
  }
}
resource "azurerm_application_gateway" "gateway" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location
  firewall_policy_id  = azurerm_web_application_firewall_policy.waf.id
  sku {
    name = "WAF_v2"
    tier = "WAF_v2"
  }
  autoscale_configuration {
    min_capacity = 1
    max_capacity = 3
  }
  identity {
    type         = "UserAssigned"
    identity_ids = [var.identity_id]
  }
  gateway_ip_configuration {
    name      = "gateway-subnet"
    subnet_id = var.subnet_id
  }
  frontend_ip_configuration {
    name                 = "public-https"
    public_ip_address_id = var.public_ip_id
  }
  frontend_port {
    name = "https"
    port = 443
  }
  # Secret material stays in Key Vault. Gateway retrieves it using its identity.
  ssl_certificate {
    name                = "frontend-cert"
    key_vault_secret_id = var.certificate_secret_id
  }
  ssl_policy {
    policy_type = "Predefined"
    policy_name = "AppGwSslPolicy20220101S"
  }
  backend_address_pool {
    name  = "private-backends"
    fqdns = var.backend_fqdns
  }
  # Re-encrypt to backend, rely on verified backend DNS and trusted certificate.
  backend_http_settings {
    name                                = "backend-https"
    cookie_based_affinity               = "Disabled"
    port                                = 443
    protocol                            = "Https"
    request_timeout                     = 30
    pick_host_name_from_backend_address = true
    probe_name                          = "healthz"
  }
  probe {
    name                                      = "healthz"
    protocol                                  = "Https"
    path                                      = "/healthz"
    interval                                  = 30
    timeout                                   = 10
    unhealthy_threshold                       = 3
    pick_host_name_from_backend_http_settings = true
    match {
      status_code = ["200-299"]
    }
  }
  http_listener {
    name                           = "https-listener"
    frontend_ip_configuration_name = "public-https"
    frontend_port_name             = "https"
    protocol                       = "Https"
    host_name                      = var.frontend_hostname
    require_sni                    = true
    ssl_certificate_name           = "frontend-cert"
  }
  request_routing_rule {
    name                       = "https-to-backend"
    rule_type                  = "Basic"
    priority                   = 100
    http_listener_name         = "https-listener"
    backend_address_pool_name  = "private-backends"
    backend_http_settings_name = "backend-https"
  }
}
output "gateway_id" { value = azurerm_application_gateway.gateway.id }

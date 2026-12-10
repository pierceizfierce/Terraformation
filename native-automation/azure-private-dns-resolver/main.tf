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


variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "hub_vnet_id" { type = string }
variable "inbound_subnet_id" { type = string }
variable "outbound_subnet_id" { type = string }
variable "spoke_vnet_id" { type = string }
variable "forward_suffix" {
  type    = string
  default = "corp.example.com."
  validation {
    condition     = can(regex("^[a-z0-9-]+([.][a-z0-9-]+)+[.]$", var.forward_suffix))
    error_message = "Use an explicit DNS suffix, not the root zone."
  }
}
variable "target_resolvers" {
  type    = set(string)
  default = ["10.90.10.53", "10.90.10.54"]
  validation {
    condition     = length(var.target_resolvers) >= 2 && length(var.target_resolvers) <= 5 && alltrue([for ip in var.target_resolvers : can(cidrnetmask("${ip}/32"))])
    error_message = "Specify 2-5 distinct approved resolver IPv4 addresses."
  }
}
# Existing dedicated delegated subnets, no modifications to existing networks.
resource "azurerm_private_dns_resolver" "hub" {
  name                = "atlas-hybrid-dns"
  resource_group_name = var.resource_group_name
  location            = var.location
  virtual_network_id  = var.hub_vnet_id
}
resource "azurerm_private_dns_resolver_inbound_endpoint" "inbound" {
  name                    = "inbound"
  location                = var.location
  private_dns_resolver_id = azurerm_private_dns_resolver.hub.id
  ip_configurations {
    private_ip_allocation_method = "Dynamic"
    subnet_id                    = var.inbound_subnet_id
  }
}
resource "azurerm_private_dns_resolver_outbound_endpoint" "outbound" {
  name                    = "outbound"
  location                = var.location
  private_dns_resolver_id = azurerm_private_dns_resolver.hub.id
  subnet_id               = var.outbound_subnet_id
}
resource "azurerm_private_dns_resolver_dns_forwarding_ruleset" "hybrid" {
  name                                       = "atlas-hybrid-rules"
  resource_group_name                        = var.resource_group_name
  location                                   = var.location
  private_dns_resolver_outbound_endpoint_ids = [azurerm_private_dns_resolver_outbound_endpoint.outbound.id]
}
resource "azurerm_private_dns_resolver_forwarding_rule" "corp" {
  name                      = "approved-corp-zone"
  dns_forwarding_ruleset_id = azurerm_private_dns_resolver_dns_forwarding_ruleset.hybrid.id
  domain_name               = var.forward_suffix
  enabled                   = true
  dynamic "target_dns_servers" {
    for_each = var.target_resolvers
    content {
      ip_address = target_dns_servers.value
      port       = 53
    }
  }
}
# Link only the explicitly approved spoke; do not create a recursive forwarding loop.
resource "azurerm_private_dns_resolver_virtual_network_link" "spoke" {
  name                      = "atlas-spoke"
  dns_forwarding_ruleset_id = azurerm_private_dns_resolver_dns_forwarding_ruleset.hybrid.id
  virtual_network_id        = var.spoke_vnet_id
}
output "inbound_endpoint_id" { value = azurerm_private_dns_resolver_inbound_endpoint.inbound.id }

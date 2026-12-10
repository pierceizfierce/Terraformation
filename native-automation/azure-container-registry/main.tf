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
    error_message = "Provide an explicit Azure subscription UUID."
  }
}

variable "location" {
  type    = string
  default = "eastus2"
}
variable "name" {
  type        = string
  description = "Globally unique lowercase registry name."
  validation {
    condition     = can(regex("^[a-z0-9]{5,50}$", var.name))
    error_message = "ACR name must be 5-50 lowercase letters or digits."
  }
}
variable "private_endpoint_subnet_id" {
  type        = string
  description = "Existing approved private endpoint subnet ARM ID."
}
variable "private_dns_zone_id" {
  type        = string
  description = "Existing privatelink.azurecr.io private DNS zone ARM ID, linked to clients."
  validation {
    condition     = endswith(lower(var.private_dns_zone_id), "/privatednszones/privatelink.azurecr.io")
    error_message = "Provide the approved privatelink.azurecr.io zone ID."
  }
}
resource "azurerm_resource_group" "lab" {
  name     = "${var.name}-rg"
  location = var.location
}
# Premium enables Private Link; public registry and admin credentials are disabled.
resource "azurerm_container_registry" "private" {
  name                          = var.name
  resource_group_name           = azurerm_resource_group.lab.name
  location                      = azurerm_resource_group.lab.location
  sku                           = "Premium"
  admin_enabled                 = false
  anonymous_pull_enabled        = false
  public_network_access_enabled = false
  network_rule_bypass_option    = "None"
}
resource "azurerm_private_endpoint" "registry" {
  name                = "${var.name}-pe"
  resource_group_name = azurerm_resource_group.lab.name
  location            = azurerm_resource_group.lab.location
  subnet_id           = var.private_endpoint_subnet_id
  private_service_connection {
    name                           = "registry"
    private_connection_resource_id = azurerm_container_registry.private.id
    subresource_names              = ["registry"]
    is_manual_connection           = false
  }
  private_dns_zone_group {
    name                 = "registry"
    private_dns_zone_ids = [var.private_dns_zone_id]
  }
}
output "login_server" { value = azurerm_container_registry.private.login_server }
output "registry_id" { value = azurerm_container_registry.private.id }

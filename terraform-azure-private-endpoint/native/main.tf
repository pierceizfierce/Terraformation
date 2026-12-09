terraform {
  required_version = ">= 1.7.0, < 2.0.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.67.0"
    }
  }
}
provider "azurerm" {
  features {}
  subscription_id                 = var.subscription_id
  resource_provider_registrations = "none"
  storage_use_azuread             = true
}
variable "subscription_id" {
  type    = string
  default = "11111111-2222-4333-8444-555555555555"
}
variable "location" {
  type    = string
  default = "eastus2"
}
variable "enable_lab" {
  type    = bool
  default = false
}
module "design" {
  source = "../modules/design"
}
locals {
  d = module.design.plan
}
resource "azurerm_resource_group" "lab" {
  count    = var.enable_lab ? 1 : 0
  name     = "atlas-private-lab-rg"
  location = var.location
}
resource "azurerm_virtual_network" "lab" {
  count               = var.enable_lab ? 1 : 0
  name                = "atlas-private-vnet"
  resource_group_name = azurerm_resource_group.lab[0].name
  location            = var.location
  address_space       = [local.d.vnet]
}
resource "azurerm_subnet" "workload" {
  count                = var.enable_lab ? 1 : 0
  name                 = "atlas-workload"
  resource_group_name  = azurerm_resource_group.lab[0].name
  virtual_network_name = azurerm_virtual_network.lab[0].name
  address_prefixes     = [local.d.workload]
}
resource "azurerm_subnet" "endpoint" {
  count                = var.enable_lab ? 1 : 0
  name                 = "atlas-private-endpoint"
  resource_group_name  = azurerm_resource_group.lab[0].name
  virtual_network_name = azurerm_virtual_network.lab[0].name
  address_prefixes     = [local.d.private_endpoint]
  # Apply NSG policy to private endpoint NICs in this dedicated subnet.
  private_endpoint_network_policies = "NetworkSecurityGroupEnabled"
}
resource "azurerm_network_security_group" "endpoint" {
  count               = var.enable_lab ? 1 : 0
  name                = "atlas-endpoint-nsg"
  resource_group_name = azurerm_resource_group.lab[0].name
  location            = var.location
  security_rule {
    name                       = "AllowWorkloadHTTPS"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "443"
    source_address_prefix      = local.d.workload
    destination_address_prefix = local.d.private_endpoint
  }
  security_rule {
    name                       = "DenyOtherInbound"
    priority                   = 200
    direction                  = "Inbound"
    access                     = "Deny"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}
resource "azurerm_subnet_network_security_group_association" "endpoint" {
  count                     = var.enable_lab ? 1 : 0
  subnet_id                 = azurerm_subnet.endpoint[0].id
  network_security_group_id = azurerm_network_security_group.endpoint[0].id
}
resource "azurerm_storage_account" "lab" {
  count                           = var.enable_lab ? 1 : 0
  name                            = local.d.storage_name
  resource_group_name             = azurerm_resource_group.lab[0].name
  location                        = var.location
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  min_tls_version                 = "TLS1_2"
  https_traffic_only_enabled      = true
  public_network_access_enabled   = local.d.public_network_access
  allow_nested_items_to_be_public = false
  shared_access_key_enabled       = local.d.shared_key
  default_to_oauth_authentication = true
}
resource "azurerm_private_dns_zone" "blob" {
  count               = var.enable_lab ? 1 : 0
  name                = local.d.dns_zone
  resource_group_name = azurerm_resource_group.lab[0].name
}
resource "azurerm_private_dns_zone_virtual_network_link" "lab" {
  count                 = var.enable_lab ? 1 : 0
  name                  = "atlas-private-dns-link"
  resource_group_name   = azurerm_resource_group.lab[0].name
  private_dns_zone_name = azurerm_private_dns_zone.blob[0].name
  virtual_network_id    = azurerm_virtual_network.lab[0].id
  registration_enabled  = false
}
resource "azurerm_private_endpoint" "blob" {
  count               = var.enable_lab ? 1 : 0
  name                = "atlas-blob-pe"
  location            = var.location
  resource_group_name = azurerm_resource_group.lab[0].name
  subnet_id           = azurerm_subnet.endpoint[0].id
  private_service_connection {
    name                           = "atlas-blob-connection"
    private_connection_resource_id = azurerm_storage_account.lab[0].id
    subresource_names              = ["blob"]
    is_manual_connection           = false
  }
  # Azure manages the DNS record from the allocated endpoint address.
  private_dns_zone_group {
    name                 = "blob"
    private_dns_zone_ids = [azurerm_private_dns_zone.blob[0].id]
  }
  depends_on = [azurerm_subnet_network_security_group_association.endpoint]
}
output "actual_private_endpoint_ip" {
  value = var.enable_lab ? azurerm_private_endpoint.blob[0].private_service_connection[0].private_ip_address : null
}

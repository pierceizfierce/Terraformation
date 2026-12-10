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
  type    = string
  default = "atlas-firewall"
}
variable "approved_https_fqdns" {
  type    = list(string)
  default = ["www.example.com"]
  validation {
    condition     = length(var.approved_https_fqdns) >= 1 && length(var.approved_https_fqdns) <= 20 && alltrue([for fqdn in var.approved_https_fqdns : can(regex("^[a-zA-Z0-9][a-zA-Z0-9.-]+[a-zA-Z0-9]$", fqdn))])
    error_message = "Use 1-20 exact DNS names, not wildcards."
  }
}
locals {
  vnet_cidr     = "10.70.0.0/16"
  firewall_cidr = "10.70.0.0/26"
  workload_cidr = "10.70.10.0/24"
}
resource "azurerm_resource_group" "lab" {
  name     = "${var.name}-rg"
  location = var.location
}
resource "azurerm_virtual_network" "lab" {
  name                = "${var.name}-vnet"
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
  address_space       = [local.vnet_cidr]
}
resource "azurerm_subnet" "firewall" {
  name                 = "AzureFirewallSubnet"
  resource_group_name  = azurerm_resource_group.lab.name
  virtual_network_name = azurerm_virtual_network.lab.name
  address_prefixes     = [local.firewall_cidr]
}
resource "azurerm_subnet" "workload" {
  name                 = "workload"
  resource_group_name  = azurerm_resource_group.lab.name
  virtual_network_name = azurerm_virtual_network.lab.name
  address_prefixes     = [local.workload_cidr]
}
resource "azurerm_public_ip" "firewall" {
  name                = "${var.name}-pip"
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
  allocation_method   = "Static"
  sku                 = "Standard"
}
resource "azurerm_firewall_policy" "lab" {
  name                     = "${var.name}-policy"
  location                 = azurerm_resource_group.lab.location
  resource_group_name      = azurerm_resource_group.lab.name
  sku                      = "Standard"
  threat_intelligence_mode = "Deny"
}
# Only approved HTTPS application traffic; unmatched traffic is denied by the firewall.
resource "azurerm_firewall_policy_rule_collection_group" "egress" {
  name               = "approved-egress"
  firewall_policy_id = azurerm_firewall_policy.lab.id
  priority           = 100
  application_rule_collection {
    name     = "approved-https"
    priority = 100
    action   = "Allow"
    rule {
      name              = "approved-web"
      source_addresses  = [local.workload_cidr]
      destination_fqdns = var.approved_https_fqdns
      protocols {
        type = "Https"
        port = 443
      }
    }
  }
}
resource "azurerm_firewall" "lab" {
  name                = var.name
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
  sku_name            = "AZFW_VNet"
  sku_tier            = "Standard"
  firewall_policy_id  = azurerm_firewall_policy.lab.id
  ip_configuration {
    name                 = "primary"
    subnet_id            = azurerm_subnet.firewall.id
    public_ip_address_id = azurerm_public_ip.firewall.id
  }
  depends_on = [azurerm_firewall_policy_rule_collection_group.egress]
}
# Apply the default route only to the new workload subnet, never AzureFirewallSubnet.
resource "azurerm_route_table" "workload" {
  name                = "${var.name}-workload-rt"
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
  route {
    name                   = "inspect-internet"
    address_prefix         = "0.0.0.0/0"
    next_hop_type          = "VirtualAppliance"
    next_hop_in_ip_address = azurerm_firewall.lab.ip_configuration[0].private_ip_address
  }
}
resource "azurerm_subnet_route_table_association" "workload" {
  subnet_id      = azurerm_subnet.workload.id
  route_table_id = azurerm_route_table.workload.id
}
output "workload_subnet_id" { value = azurerm_subnet.workload.id }
output "firewall_private_ip" { value = azurerm_firewall.lab.ip_configuration[0].private_ip_address }

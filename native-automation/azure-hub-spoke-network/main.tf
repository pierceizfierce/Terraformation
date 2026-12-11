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
  default = "atlas-hub-spoke"
  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,35}$", var.name))
    error_message = "Use a short lowercase lab name."
  }
}
# Each /16 is unique. Subnet addresses are derived instead of duplicated.
variable "networks" {
  type = map(string)
  default = {
    hub  = "10.60.0.0/16"
    app  = "10.61.0.0/16"
    data = "10.62.0.0/16"
  }
  validation {
    condition     = contains(keys(var.networks), "hub") && length(var.networks) >= 2 && length(var.networks) <= 6 && alltrue([for name, cidr in var.networks : can(regex("^[a-z][a-z0-9-]{0,15}$", name)) && can(cidrnetmask(cidr)) && endswith(cidr, "/16") && try(cidrhost(cidr, 0) == split("/", cidr)[0], false)]) && length(toset(values(var.networks))) == length(var.networks)
    error_message = "Include hub plus 1-5 spokes, with distinct canonical IPv4 /16 networks."
  }
}
locals {
  spokes = { for name, cidr in var.networks : name => cidr if name != "hub" }
}
resource "azurerm_resource_group" "lab" {
  name     = "${var.name}-rg"
  location = var.location
}
resource "azurerm_virtual_network" "network" {
  for_each            = var.networks
  name                = "${var.name}-${each.key}"
  resource_group_name = azurerm_resource_group.lab.name
  location            = azurerm_resource_group.lab.location
  address_space       = [each.value]
}
resource "azurerm_subnet" "workload" {
  for_each             = var.networks
  name                 = each.key == "hub" ? "management" : "workload"
  resource_group_name  = azurerm_resource_group.lab.name
  virtual_network_name = azurerm_virtual_network.network[each.key].name
  address_prefixes     = [cidrsubnet(each.value, 8, 10)]
}
# Peering is directional. Disable transitive forwarding and gateway transit by default.
resource "azurerm_virtual_network_peering" "hub_to_spoke" {
  for_each                     = local.spokes
  name                         = "hub-to-${each.key}"
  resource_group_name          = azurerm_resource_group.lab.name
  virtual_network_name         = azurerm_virtual_network.network["hub"].name
  remote_virtual_network_id    = azurerm_virtual_network.network[each.key].id
  allow_virtual_network_access = true
  allow_forwarded_traffic      = false
  allow_gateway_transit        = false
  use_remote_gateways          = false
}
resource "azurerm_virtual_network_peering" "spoke_to_hub" {
  for_each                     = local.spokes
  name                         = "${each.key}-to-hub"
  resource_group_name          = azurerm_resource_group.lab.name
  virtual_network_name         = azurerm_virtual_network.network[each.key].name
  remote_virtual_network_id    = azurerm_virtual_network.network["hub"].id
  allow_virtual_network_access = true
  allow_forwarded_traffic      = false
  allow_gateway_transit        = false
  use_remote_gateways          = false
}
# No workload ingress until a service owner approves specific sources/ports.
resource "azurerm_network_security_group" "spokes" {
  for_each            = local.spokes
  name                = "${var.name}-${each.key}-nsg"
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
  security_rule {
    name                       = "DenyUnapprovedInbound"
    priority                   = 4000
    direction                  = "Inbound"
    access                     = "Deny"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}
resource "azurerm_subnet_network_security_group_association" "spokes" {
  for_each                  = local.spokes
  subnet_id                 = azurerm_subnet.workload[each.key].id
  network_security_group_id = azurerm_network_security_group.spokes[each.key].id
}
output "vnet_ids" { value = { for k, v in azurerm_virtual_network.network : k => v.id } }
output "subnet_ids" { value = { for k, v in azurerm_subnet.workload : k => v.id } }

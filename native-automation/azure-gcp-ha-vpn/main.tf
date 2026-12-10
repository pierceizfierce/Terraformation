terraform {
  required_version = ">= 1.7.0, < 2.0.0"
  required_providers {
    azurerm = { source = "hashicorp/azurerm", version = "4.67.0" }
    google  = { source = "hashicorp/google", version = "7.9.0" }
  }
}
provider "azurerm" {
  features {}
  subscription_id                 = var.subscription_id
  resource_provider_registrations = "none"
}
provider "google" {
  project = var.gcp_project_id
  region  = var.gcp_region
}
variable "subscription_id" { type = string }
variable "azure_resource_group" { type = string }
variable "azure_location" {
  type    = string
  default = "eastus2"
}
variable "azure_gateway_id" {
  type        = string
  description = "Existing active-active, route-based, BGP-enabled Azure VPN gateway."
  validation {
    condition     = startswith(lower(var.azure_gateway_id), "/subscriptions/") && strcontains(lower(var.azure_gateway_id), "/virtualnetworkgateways/")
    error_message = "Supply a complete Azure VPN gateway ARM ID."
  }
}
variable "azure_gateway_public_ips" {
  type        = tuple([string, string])
  description = "Existing gateway interface public IPv4 addresses, in interface order."
  validation {
    condition     = length(toset(var.azure_gateway_public_ips)) == 2 && alltrue([for ip in var.azure_gateway_public_ips : can(cidrnetmask("${ip}/32"))])
    error_message = "Supply two distinct IPv4 addresses."
  }
}
# Two-phase setup: first provision GCP, then use verified interface IPs.
variable "gcp_gateway_public_ips" {
  type        = tuple([string, string])
  default     = null
  description = "GCP HA gateway public IPs in interface ID order; null creates GCP side only."
  validation {
    condition     = var.gcp_gateway_public_ips == null ? true : length(toset(var.gcp_gateway_public_ips)) == 2 && alltrue([for ip in var.gcp_gateway_public_ips : can(cidrnetmask("${ip}/32"))])
    error_message = "Supply two distinct verified IPv4 addresses, or null for phase one."
  }
}

variable "azure_asn" {
  type    = number
  default = 65515
}
variable "gcp_asn" {
  type    = number
  default = 64514
}
variable "gcp_project_id" { type = string }
variable "gcp_region" {
  type    = string
  default = "us-central1"
}
variable "gcp_network_id" {
  type        = string
  description = "Existing VPC network self link."
}
variable "name" {
  type    = string
  default = "atlas-hybrid"
}
variable "gcp_advertised_cidrs" {
  type    = set(string)
  default = ["10.90.10.0/24"]
  validation {
    condition     = length(var.gcp_advertised_cidrs) > 0 && alltrue([for cidr in var.gcp_advertised_cidrs : can(cidrnetmask(cidr)) && cidr != "0.0.0.0/0"])
    error_message = "Advertise only reviewed non-default IPv4 prefixes."
  }
}
variable "shared_keys" {
  type        = map(string)
  sensitive   = true
  description = "Two independently generated PSKs supplied via protected environment or secret store; Terraform state stores them."
  validation {
    condition     = try(toset(keys(var.shared_keys)) == toset(["0", "1"]) && alltrue([for k in values(var.shared_keys) : length(k) >= 32 && length(k) <= 64]) && var.shared_keys["0"] != var.shared_keys["1"], false)
    error_message = "Supply two distinct PSKs of 32-64 characters, keyed 0 and 1."
  }
}
# AZ gateway must already use these custom APIPA addresses on the corresponding interfaces.
locals {
  links = {
    "0" = { interface = 0, google_bgp = "169.254.21.1", google_range = "169.254.21.1/30", azure_bgp = "169.254.21.2" }
    "1" = { interface = 1, google_bgp = "169.254.22.1", google_range = "169.254.22.1/30", azure_bgp = "169.254.22.2" }
  }
}
resource "google_compute_ha_vpn_gateway" "ha" {
  name    = "${var.name}-ha"
  region  = var.gcp_region
  network = var.gcp_network_id
}
resource "google_compute_external_vpn_gateway" "azure" {
  name            = "${var.name}-azure-peer"
  redundancy_type = "TWO_IPS_REDUNDANCY"
  dynamic "interface" {
    for_each = local.links
    content {
      id         = interface.value.interface
      ip_address = var.azure_gateway_public_ips[interface.value.interface]
    }
  }
}
resource "google_compute_router" "bgp" {
  name    = "${var.name}-router"
  network = var.gcp_network_id
  region  = var.gcp_region
  bgp {
    asn            = var.gcp_asn
    advertise_mode = "CUSTOM"
    dynamic "advertised_ip_ranges" {
      for_each = var.gcp_advertised_cidrs
      content {
        range = advertised_ip_ranges.value
      }
    }
  }
  lifecycle {
    precondition {
      condition     = var.gcp_asn >= 64512 && var.gcp_asn <= 65534 && var.azure_asn != var.gcp_asn
      error_message = "Use distinct ASNs and an approved GCP private 16-bit ASN."
    }
  }
}
# One tunnel per HA gateway interface and corresponding Azure interface.
resource "google_compute_vpn_tunnel" "tunnel" {
  for_each                        = local.links
  name                            = "${var.name}-tunnel-${each.key}"
  region                          = var.gcp_region
  vpn_gateway                     = google_compute_ha_vpn_gateway.ha.id
  vpn_gateway_interface           = each.value.interface
  peer_external_gateway           = google_compute_external_vpn_gateway.azure.id
  peer_external_gateway_interface = each.value.interface
  router                          = google_compute_router.bgp.id
  ike_version                     = 2
  shared_secret                   = var.shared_keys[each.key]
}
resource "google_compute_router_interface" "bgp" {
  for_each   = local.links
  name       = "${var.name}-if-${each.key}"
  region     = var.gcp_region
  router     = google_compute_router.bgp.name
  ip_range   = each.value.google_range
  vpn_tunnel = google_compute_vpn_tunnel.tunnel[each.key].name
}
resource "google_compute_router_peer" "azure" {
  for_each        = local.links
  name            = "${var.name}-peer-${each.key}"
  region          = var.gcp_region
  router          = google_compute_router.bgp.name
  interface       = google_compute_router_interface.bgp[each.key].name
  peer_ip_address = each.value.azure_bgp
  peer_asn        = var.azure_asn
}
# Azure connection objects target the GCP external addresses assigned to HA interfaces.
resource "azurerm_local_network_gateway" "gcp" {
  for_each            = var.gcp_gateway_public_ips == null ? {} : local.links
  name                = "${var.name}-gcp-${each.key}"
  resource_group_name = var.azure_resource_group
  location            = var.azure_location
  gateway_address     = var.gcp_gateway_public_ips[each.value.interface]
  bgp_settings {
    asn                 = var.gcp_asn
    bgp_peering_address = each.value.google_bgp
  }
}
resource "azurerm_virtual_network_gateway_connection" "gcp" {
  for_each                   = var.gcp_gateway_public_ips == null ? {} : local.links
  name                       = "${var.name}-gcp-${each.key}"
  resource_group_name        = var.azure_resource_group
  location                   = var.azure_location
  type                       = "IPsec"
  virtual_network_gateway_id = var.azure_gateway_id
  local_network_gateway_id   = azurerm_local_network_gateway.gcp[each.key].id
  bgp_enabled                = true
  connection_protocol        = "IKEv2"
  shared_key                 = var.shared_keys[each.key]
  custom_bgp_addresses {
    primary   = local.links["0"].azure_bgp
    secondary = local.links["1"].azure_bgp
  }
  lifecycle {
    precondition {
      condition     = startswith(lower(var.azure_gateway_id), lower("/subscriptions/${var.subscription_id}/"))
      error_message = "Gateway must be in the explicit Azure subscription."
    }
  }
}
output "gcp_vpn_gateway" { value = google_compute_ha_vpn_gateway.ha.name }
output "azure_connection_ids" { value = { for k, v in azurerm_virtual_network_gateway_connection.gcp : k => v.id } }

output "gcp_gateway_interfaces" {
  description = "Verify interface IDs and public IPs before enabling the Azure phase."
  value       = google_compute_ha_vpn_gateway.ha.vpn_interfaces
}

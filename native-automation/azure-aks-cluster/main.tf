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
  resource_provider_registrations = "none" # Operators register required providers separately.
}

variable "subscription_id" {
  type        = string
  description = "Explicit target subscription ID; authenticate with Azure CLI or workload identity."
  validation {
    condition     = can(regex("^[0-9a-fA-F-]{36}$", var.subscription_id))
    error_message = "Supply a valid Azure subscription UUID."
  }
}

variable "location" {
  type    = string
  default = "eastus2"
}

variable "name" {
  type    = string
  default = "atlas-aks-lab"
  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,30}[a-z0-9]$", var.name))
    error_message = "Name must be 4-32 lowercase letters, digits and hyphens."
  }
}

variable "admin_group_object_ids" {
  type        = set(string)
  description = "Existing Entra group object IDs approved for AKS administration."
  validation {
    condition     = length(var.admin_group_object_ids) > 0 && alltrue([for id in var.admin_group_object_ids : can(regex("^[0-9a-fA-F-]{36}$", id))])
    error_message = "Provide at least one valid Entra group object ID."
  }
}

variable "node_size" {
  type    = string
  default = "Standard_D4s_v5"
}

variable "system_nodes" {
  type    = number
  default = 2
  validation {
    condition     = var.system_nodes >= 2 && var.system_nodes <= 5 && floor(var.system_nodes) == var.system_nodes
    error_message = "Use 2-5 system nodes for this lab."
  }
}

# Distinct RFC1918 ranges are illustrative only; validate against enterprise IPAM before deployment.
locals {
  vnet_cidr    = "10.40.0.0/16"
  node_cidr    = cidrsubnet(local.vnet_cidr, 8, 10)
  pod_cidr     = "10.244.0.0/16"
  service_cidr = "10.96.0.0/16"
  tags         = { workload = "network-engineering-lab", managed_by = "terraform" }
}

resource "azurerm_resource_group" "lab" {
  name     = "${var.name}-rg"
  location = var.location
  tags     = local.tags
}

resource "azurerm_virtual_network" "lab" {
  name                = "${var.name}-vnet"
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
  address_space       = [local.vnet_cidr]
  tags                = local.tags
}

resource "azurerm_subnet" "nodes" {
  name                 = "aks-nodes"
  resource_group_name  = azurerm_resource_group.lab.name
  virtual_network_name = azurerm_virtual_network.lab.name
  address_prefixes     = [local.node_cidr]
}

# User-assigned identity can receive its scoped network role before cluster creation.
resource "azurerm_user_assigned_identity" "cluster" {
  name                = "${var.name}-identity"
  resource_group_name = azurerm_resource_group.lab.name
  location            = azurerm_resource_group.lab.location
  tags                = local.tags
}

resource "azurerm_role_assignment" "subnet" {
  scope                = azurerm_subnet.nodes.id
  role_definition_name = "Network Contributor"
  principal_id         = azurerm_user_assigned_identity.cluster.principal_id
  principal_type       = "ServicePrincipal"
}

resource "azurerm_kubernetes_cluster" "lab" {
  name                                = var.name
  location                            = azurerm_resource_group.lab.location
  resource_group_name                 = azurerm_resource_group.lab.name
  dns_prefix                          = var.name
  private_cluster_enabled             = true
  private_cluster_public_fqdn_enabled = false
  local_account_disabled              = true
  role_based_access_control_enabled   = true
  oidc_issuer_enabled                 = true
  workload_identity_enabled           = true
  sku_tier                            = "Standard"

  azure_active_directory_role_based_access_control {
    azure_rbac_enabled     = true
    admin_group_object_ids = var.admin_group_object_ids
  }

  identity {
    type         = "UserAssigned"
    identity_ids = [azurerm_user_assigned_identity.cluster.id]
  }

  # Azure CNI Overlay preserves VNet addresses; Cilium enforces workload policies.
  network_profile {
    network_plugin      = "azure"
    network_plugin_mode = "overlay"
    network_data_plane  = "cilium"
    network_policy      = "cilium"
    pod_cidr            = local.pod_cidr
    service_cidr        = local.service_cidr
    dns_service_ip      = cidrhost(local.service_cidr, 10)
    load_balancer_sku   = "standard"
    outbound_type       = "loadBalancer"
  }

  default_node_pool {
    name                         = "system"
    vm_size                      = var.node_size
    node_count                   = var.system_nodes
    vnet_subnet_id               = azurerm_subnet.nodes.id
    node_public_ip_enabled       = false
    only_critical_addons_enabled = true
    upgrade_settings {
      max_surge = "33%"
    }
  }
  tags       = local.tags
  depends_on = [azurerm_role_assignment.subnet]
}

# No kubeconfig, client certificate or access token is emitted.
output "cluster_id" { value = azurerm_kubernetes_cluster.lab.id }
output "cluster_name" { value = azurerm_kubernetes_cluster.lab.name }
output "resource_group" { value = azurerm_resource_group.lab.name }
output "node_subnet_id" { value = azurerm_subnet.nodes.id }

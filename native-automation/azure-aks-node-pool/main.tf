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
}
variable "subscription_id" {
  type = string
}
variable "cluster_id" {
  type        = string
  description = "ID of an existing AKS cluster; no cluster replacement is performed."
  validation {
    condition     = can(regex("(?i)^/subscriptions/[^/]+/resourcegroups/[^/]+/providers/microsoft.containerservice/managedclusters/[^/]+$", var.cluster_id))
    error_message = "Use the full AKS ARM resource ID."
  }
}
variable "node_subnet_id" {
  type        = string
  description = "Approved AKS node subnet; cluster managed identity needs network access."
}
variable "pool_name" {
  type    = string
  default = "apps"
  validation {
    condition     = can(regex("^[a-z][a-z0-9]{0,11}$", var.pool_name))
    error_message = "Linux pool names must be 1-12 lowercase alphanumeric characters, beginning with a letter."
  }
}
variable "vm_size" {
  type    = string
  default = "Standard_D4s_v5"
}
variable "capacity" {
  type    = object({ minimum = number, initial = number, maximum = number })
  default = { minimum = 1, initial = 2, maximum = 4 }
  validation {
    condition     = var.capacity.minimum >= 1 && var.capacity.minimum <= var.capacity.initial && var.capacity.initial <= var.capacity.maximum && var.capacity.maximum <= 10 && alltrue([for n in values(var.capacity) : floor(n) == n])
    error_message = "Use ordered integers 1 <= min <= initial <= max <= 10."
  }
}

# Dedicated application pool, isolated from the system pool; autoscaler owns runtime size.
resource "azurerm_kubernetes_cluster_node_pool" "apps" {
  name                   = var.pool_name
  kubernetes_cluster_id  = var.cluster_id
  vnet_subnet_id         = var.node_subnet_id
  vm_size                = var.vm_size
  mode                   = "User"
  auto_scaling_enabled   = true
  min_count              = var.capacity.minimum
  node_count             = var.capacity.initial
  max_count              = var.capacity.maximum
  node_public_ip_enabled = false
  node_labels            = { workload = "application" }
  upgrade_settings {
    max_surge = "33%"
  }
  lifecycle {
    ignore_changes = [node_count] # Avoid fighting cluster autoscaler after the initial deployment.
    precondition {
      condition     = startswith(lower(var.cluster_id), lower("/subscriptions/${var.subscription_id}/")) && startswith(lower(var.node_subnet_id), lower("/subscriptions/${var.subscription_id}/"))
      error_message = "Cluster and subnet must belong to the explicit target subscription."
    }
  }
}
output "node_pool_id" { value = azurerm_kubernetes_cluster_node_pool.apps.id }

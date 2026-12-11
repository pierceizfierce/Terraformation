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
variable "vpn_gateway_id" {
  type = string
  validation {
    condition     = strcontains(lower(var.vpn_gateway_id), "/providers/microsoft.network/virtualnetworkgateways/")
    error_message = "Supply a VNet VPN gateway ARM ID, not a Virtual WAN gateway."
  }
}
variable "action_group_id" {
  type = string
  validation {
    condition     = strcontains(lower(var.action_group_id), "/providers/microsoft.insights/actiongroups/")
    error_message = "Supply an existing approved Azure Monitor action group ID."
  }
}
variable "drop_threshold" {
  type    = number
  default = 100
  validation {
    condition     = var.drop_threshold >= 1 && floor(var.drop_threshold) == var.drop_threshold
    error_message = "Set a positive integer packet-drop threshold based on a baseline."
  }
}
locals {
  metrics = {
    ingress = "TunnelIngressPacketDropCount"
    egress  = "TunnelEgressPacketDropCount"
  }
}
# Alert on independently evaluated tunnel time series; no automatic remediation.
resource "azurerm_monitor_metric_alert" "packet_drop" {
  for_each            = local.metrics
  name                = "atlas-vpn-${each.key}-drop"
  resource_group_name = var.resource_group_name
  scopes              = [var.vpn_gateway_id]
  description         = "VPN ${each.key} packet drops exceed reviewed 5-minute threshold"
  severity            = 2
  frequency           = "PT1M"
  window_size         = "PT5M"
  enabled             = true
  auto_mitigate       = true
  criteria {
    metric_namespace       = "Microsoft.Network/virtualNetworkGateways"
    metric_name            = each.value
    aggregation            = "Total"
    operator               = "GreaterThan"
    threshold              = var.drop_threshold
    skip_metric_validation = false
    dimension {
      name     = "ConnectionName"
      operator = "Include"
      values   = ["*"]
    }
    dimension {
      name     = "RemoteIP"
      operator = "Include"
      values   = ["*"]
    }
    dimension {
      name     = "Instance"
      operator = "Include"
      values   = ["*"]
    }
  }
  action {
    action_group_id = var.action_group_id
  }
  lifecycle {
    precondition {
      condition     = startswith(lower(var.vpn_gateway_id), lower("/subscriptions/${var.subscription_id}/")) && startswith(lower(var.action_group_id), lower("/subscriptions/${var.subscription_id}/"))
      error_message = "Gateway and action group must belong to the selected subscription."
    }
  }
}
output "alert_ids" { value = { for k, v in azurerm_monitor_metric_alert.packet_drop : k => v.id } }

terraform {
  required_version = ">= 1.7.0, < 2.0.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.67.0"
    }
    google = {
      source  = "hashicorp/google"
      version = "7.9.0"
    }
  }
}

# Separate optional module: provider credentials are never used by the root.
# Both providers use approved platform-native credential mechanisms.
provider "azurerm" {
  subscription_id = var.azure_subscription_id
  features {}
  resource_provider_registrations = "none"
}
provider "google" {
  project = var.gcp_project
}

variable "enable_native_alerts" {
  type    = bool
  default = false
}
variable "azure_subscription_id" {
  type    = string
  default = "11111111-2222-4333-8444-555555555555"
}
variable "azure_resource_group" {
  type    = string
  default = "atlas-network-monitoring-rg"
}
variable "azure_gateway_name" {
  type    = string
  default = "atlas-vpn-gateway"
}
variable "azure_peer_ips" {
  type    = list(string)
  default = ["169.254.21.2", "169.254.22.2"]
}
variable "azure_action_group_ids" {
  description = "Approved existing action groups; empty means no outbound notifications."
  type        = set(string)
  default     = []
}
variable "gcp_project" {
  type    = string
  default = "atlas-network-lab"
}
variable "gcp_tunnel_names" {
  type    = set(string)
  default = ["atlas-azure-primary", "atlas-azure-secondary"]
}
variable "gcp_notification_channels" {
  description = "Approved existing channel resource names; no external messages by default."
  type        = list(string)
  default     = []
}

locals {
  azure_gateway_id = "/subscriptions/${var.azure_subscription_id}/resourceGroups/${var.azure_resource_group}/providers/Microsoft.Network/virtualNetworkGateways/${var.azure_gateway_name}"
}

# BGP Peer Status is 1 connected, 0 not connected. Average below 1 means
# degraded during the window; dimensions avoid hiding individual peer/instance state.
resource "azurerm_monitor_metric_alert" "bgp_peer" {
  count               = var.enable_native_alerts ? 1 : 0
  name                = "atlas-vpn-bgp-peer-health"
  resource_group_name = var.azure_resource_group
  scopes              = [local.azure_gateway_id]
  description         = "Review peer status, IPsec and expected prefixes."
  severity            = 1
  frequency           = "PT5M"
  window_size         = "PT15M"
  enabled             = true
  auto_mitigate       = true
  criteria {
    metric_namespace = "Microsoft.Network/virtualNetworkGateways"
    metric_name      = "BgpPeerStatus"
    aggregation      = "Average"
    operator         = "LessThan"
    threshold        = 1
    dimension {
      name     = "BgpPeerAddress"
      operator = "Include"
      values   = var.azure_peer_ips
    }
    dimension {
      name     = "Instance"
      operator = "Include"
      values   = ["*"]
    }
  }
  dynamic "action" {
    for_each = var.azure_action_group_ids
    content {
      action_group_id = action.value
    }
  }
}

# One policy per existing tunnel. Use min alignment to observe a non-established
# sample; a retest window avoids reacting to isolated transients.
resource "google_monitoring_alert_policy" "tunnel" {
  for_each              = var.enable_native_alerts ? var.gcp_tunnel_names : toset([])
  project               = var.gcp_project
  display_name          = "Atlas VPN tunnel health - ${each.key}"
  combiner              = "OR"
  enabled               = true
  notification_channels = var.gcp_notification_channels
  conditions {
    display_name = "Tunnel not established"
    condition_threshold {
      filter          = "metric.type=\"vpn.googleapis.com/tunnel_established\" AND resource.type=\"vpn_gateway\" AND metric.labels.tunnel_name=\"${each.key}\""
      comparison      = "COMPARISON_LT"
      threshold_value = 1
      duration        = "300s"
      aggregations {
        alignment_period   = "300s"
        per_series_aligner = "ALIGN_MIN"
      }
    }
  }
  conditions {
    display_name = "Tunnel telemetry absent"
    condition_absent {
      filter   = "metric.type=\"vpn.googleapis.com/tunnel_established\" AND resource.type=\"vpn_gateway\" AND metric.labels.tunnel_name=\"${each.key}\""
      duration = "600s"
    }
  }
  documentation {
    mime_type = "text/markdown"
    content   = "Check Cloud VPN state, IKE/IPsec logs and Cloud Router BGP. Correlate both endpoints before remediation."
  }
}

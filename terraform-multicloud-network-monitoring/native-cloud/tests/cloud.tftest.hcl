mock_provider "azurerm" {}
mock_provider "google" {}

run "disabled_by_default" {
  command = plan
  assert {
    condition     = length(azurerm_monitor_metric_alert.bgp_peer) == 0 && length(google_monitoring_alert_policy.tunnel) == 0
    error_message = "Native alerts must be opt-in."
  }
}
run "mock_native_alerts" {
  command = plan
  variables {
    enable_native_alerts = true
  }
  assert {
    condition     = length(azurerm_monitor_metric_alert.bgp_peer) == 1 && length(google_monitoring_alert_policy.tunnel) == 2
    error_message = "Expected one Azure and two GCP metric alert resources."
  }
  assert {
    condition     = length(var.azure_action_group_ids) == 0 && length(var.gcp_notification_channels) == 0
    error_message = "Demo must not send notifications."
  }
}

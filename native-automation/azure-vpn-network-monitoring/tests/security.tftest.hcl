mock_provider "azurerm" {}
variables {
  subscription_id     = "11111111-2222-4333-8444-555555555555"
  resource_group_name = "atlas-example-rg"
  vpn_gateway_id      = "/subscriptions/11111111-2222-4333-8444-555555555555/resourceGroups/atlas-example-rg/providers/Microsoft.Network/virtualNetworkGateways/atlas-vpn"
  action_group_id     = "/subscriptions/11111111-2222-4333-8444-555555555555/resourceGroups/atlas-example-rg/providers/Microsoft.Insights/actionGroups/atlas-ops"
}
run "two_packet_drop_alerts" {
  command = plan
  assert {
    condition     = length(azurerm_monitor_metric_alert.packet_drop) == 2 && alltrue([for a in values(azurerm_monitor_metric_alert.packet_drop) : a.enabled && one(a.criteria).aggregation == "Total"])
    error_message = "Expected separate enabled ingress and egress Total alerts."
  }
}
run "reject_zero_threshold" {
  command = plan
  variables { drop_threshold = 0 }
  expect_failures = [var.drop_threshold]
}

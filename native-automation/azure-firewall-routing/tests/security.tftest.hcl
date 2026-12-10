mock_provider "azurerm" {}
variables { subscription_id = "11111111-2222-4333-8444-555555555555" }

run "inspection_path" {
  command = plan
  assert {
    condition     = azurerm_firewall_policy.lab.threat_intelligence_mode == "Deny"
    error_message = "Threat intelligence deny must be enabled."
  }
  assert {
    condition     = one(azurerm_route_table.workload.route).next_hop_type == "VirtualAppliance" && one(azurerm_route_table.workload.route).address_prefix == "0.0.0.0/0"
    error_message = "Default route must target firewall inspection."
  }
}
run "reject_wildcard" {
  command = plan
  variables { approved_https_fqdns = ["*.example.com"] }
  expect_failures = [var.approved_https_fqdns]
}

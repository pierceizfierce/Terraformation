mock_provider "azurerm" {}
variables { subscription_id = "11111111-2222-4333-8444-555555555555" }

run "segmented_peerings" {
  command = plan
  assert {
    condition     = length(azurerm_virtual_network_peering.hub_to_spoke) == 2 && length(azurerm_virtual_network_peering.spoke_to_hub) == 2
    error_message = "Both directions of each spoke must be provisioned."
  }
  assert {
    condition     = alltrue([for p in values(azurerm_virtual_network_peering.hub_to_spoke) : !p.allow_forwarded_traffic && !p.allow_gateway_transit])
    error_message = "No transit forwarding by default."
  }
}
run "reject_overlaps" {
  command = plan
  variables { networks = { hub = "10.60.0.0/16", app = "10.60.0.0/16" } }
  expect_failures = [var.networks]
}

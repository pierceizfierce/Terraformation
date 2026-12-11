mock_provider "azurerm" {}
mock_provider "google" {}
variables {
  subscription_id          = "11111111-2222-4333-8444-555555555555"
  azure_resource_group     = "atlas-example-rg"
  azure_gateway_id         = "/subscriptions/11111111-2222-4333-8444-555555555555/resourceGroups/atlas-example-rg/providers/Microsoft.Network/virtualNetworkGateways/atlas-gateway"
  azure_gateway_public_ips = ["192.0.2.10", "192.0.2.20"]
  gcp_project_id           = "atlas-example-lab"
  gcp_network_id           = "projects/atlas-example-lab/global/networks/atlas-vpc"
  # Deliberately fake test strings; never use these for a tunnel.
  shared_keys = { "0" = "mock-only-not-a-real-secret-000000", "1" = "mock-only-not-a-real-secret-111111" }
}
run "gcp_first_phase" {
  command = plan
  assert {
    condition     = length(google_compute_vpn_tunnel.tunnel) == 2 && length(azurerm_virtual_network_gateway_connection.gcp) == 0
    error_message = "First phase creates GCP tunnels but no Azure connections."
  }
}
run "dual_bgp_links" {
  variables { gcp_gateway_public_ips = ["198.51.100.10", "198.51.100.20"] }
  command = plan
  assert {
    condition     = length(google_compute_vpn_tunnel.tunnel) == 2 && length(azurerm_virtual_network_gateway_connection.gcp) == 2 && length(google_compute_router_peer.azure) == 2
    error_message = "Require 2 tunnels and 2 BGP peers."
  }
  assert {
    condition     = alltrue([for t in values(google_compute_vpn_tunnel.tunnel) : t.ike_version == 2]) && alltrue([for c in values(azurerm_virtual_network_gateway_connection.gcp) : c.bgp_enabled && c.connection_protocol == "IKEv2"])
    error_message = "Require IKEv2 and BGP."
  }
}
run "reject_duplicate_gateway_ips" {
  command = plan
  variables { azure_gateway_public_ips = ["192.0.2.10", "192.0.2.10"] }
  expect_failures = [var.azure_gateway_public_ips]
}

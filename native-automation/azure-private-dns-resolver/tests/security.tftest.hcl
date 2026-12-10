mock_provider "azurerm" {}
variables {
  subscription_id     = "11111111-2222-4333-8444-555555555555"
  resource_group_name = "atlas-example-rg"
  location            = "eastus2"
  hub_vnet_id         = "/subscriptions/11111111-2222-4333-8444-555555555555/resourceGroups/atlas-example-rg/providers/Microsoft.Network/virtualNetworks/hub"
  inbound_subnet_id   = "/subscriptions/11111111-2222-4333-8444-555555555555/resourceGroups/atlas-example-rg/providers/Microsoft.Network/virtualNetworks/hub/subnets/dns-in"
  outbound_subnet_id  = "/subscriptions/11111111-2222-4333-8444-555555555555/resourceGroups/atlas-example-rg/providers/Microsoft.Network/virtualNetworks/hub/subnets/dns-out"
  spoke_vnet_id       = "/subscriptions/11111111-2222-4333-8444-555555555555/resourceGroups/atlas-example-rg/providers/Microsoft.Network/virtualNetworks/spoke"
}
run "bounded_forwarding" {
  command = plan
  assert {
    condition     = azurerm_private_dns_resolver_forwarding_rule.corp.domain_name == "corp.example.com." && length(azurerm_private_dns_resolver_forwarding_rule.corp.target_dns_servers) == 2
    error_message = "Expect two targets and a specific suffix."
  }
}
run "reject_root" {
  command = plan
  variables { forward_suffix = "." }
  expect_failures = [var.forward_suffix]
}

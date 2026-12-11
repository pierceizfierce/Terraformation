mock_provider "azurerm" {}
variables {
  subscription_id            = "11111111-2222-4333-8444-555555555555"
  name                       = "atlasexampleacr"
  private_endpoint_subnet_id = "/subscriptions/11111111-2222-4333-8444-555555555555/resourceGroups/atlas-rg/providers/Microsoft.Network/virtualNetworks/atlas-vnet/subnets/private-endpoints"
  private_dns_zone_id        = "/subscriptions/11111111-2222-4333-8444-555555555555/resourceGroups/atlas-rg/providers/Microsoft.Network/privateDnsZones/privatelink.azurecr.io"
}
run "private_registry" {
  command = plan
  assert {
    condition     = !azurerm_container_registry.private.public_network_access_enabled && !azurerm_container_registry.private.admin_enabled && !azurerm_container_registry.private.anonymous_pull_enabled
    error_message = "No public/admin/anonymous access."
  }
  assert {
    condition     = azurerm_container_registry.private.sku == "Premium"
    error_message = "Private Link requires Premium."
  }
}
run "reject_invalid_name" {
  command = plan
  variables { name = "Bad.Registry" }
  expect_failures = [var.name]
}

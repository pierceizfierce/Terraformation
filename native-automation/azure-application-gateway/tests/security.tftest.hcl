mock_provider "azurerm" {}
variables {
  subscription_id             = "11111111-2222-4333-8444-555555555555"
  resource_group_name         = "atlas-example-rg"
  subnet_id                   = "/subscriptions/11111111-2222-4333-8444-555555555555/resourceGroups/atlas-example-rg/providers/Microsoft.Network/virtualNetworks/atlas-vnet/subnets/appgw"
  public_ip_id                = "/subscriptions/11111111-2222-4333-8444-555555555555/resourceGroups/atlas-example-rg/providers/Microsoft.Network/publicIPAddresses/atlas-appgw-pip"
  identity_id                 = "/subscriptions/11111111-2222-4333-8444-555555555555/resourceGroups/atlas-example-rg/providers/Microsoft.ManagedIdentity/userAssignedIdentities/atlas-gateway"
  certificate_secret_id       = "https://atlas-example-vault.vault.azure.net/secrets/web-cert"
  frontend_hostname           = "web.example.com"
  backend_fqdns               = ["origin.example.com"]
  acknowledge_public_frontend = true
}
run "https_waf" {
  command = plan
  assert {
    condition     = azurerm_web_application_firewall_policy.waf.policy_settings[0].mode == "Prevention" && azurerm_web_application_firewall_policy.waf.policy_settings[0].enabled
    error_message = "WAF must be enabled in prevention mode."
  }
  assert {
    condition     = one(azurerm_application_gateway.gateway.http_listener).protocol == "Https" && one(azurerm_application_gateway.gateway.backend_http_settings).protocol == "Https"
    error_message = "Require HTTPS frontend and backend."
  }
}
run "reject_unacknowledged_public_listener" {
  command = plan
  variables { acknowledge_public_frontend = false }
  expect_failures = [var.acknowledge_public_frontend]
}

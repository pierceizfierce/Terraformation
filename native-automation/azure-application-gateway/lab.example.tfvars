# Fictional example. Never run a real cloud or Kubernetes plan with these values.
subscription_id             = "11111111-2222-4333-8444-555555555555"
resource_group_name         = "atlas-example-rg"
subnet_id                   = "/subscriptions/11111111-2222-4333-8444-555555555555/resourceGroups/atlas-example-rg/providers/Microsoft.Network/virtualNetworks/atlas-vnet/subnets/appgw"
public_ip_id                = "/subscriptions/11111111-2222-4333-8444-555555555555/resourceGroups/atlas-example-rg/providers/Microsoft.Network/publicIPAddresses/atlas-appgw-pip"
identity_id                 = "/subscriptions/11111111-2222-4333-8444-555555555555/resourceGroups/atlas-example-rg/providers/Microsoft.ManagedIdentity/userAssignedIdentities/atlas-gateway"
certificate_secret_id       = "https://atlas-example-vault.vault.azure.net/secrets/web-cert"
frontend_hostname           = "web.example.com"
backend_fqdns               = ["origin.example.com"]
acknowledge_public_frontend = false

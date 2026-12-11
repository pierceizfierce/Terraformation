# Fictional identifiers and lab-only addresses. Do not deploy unchanged.
subscription_id          = "11111111-2222-4333-8444-555555555555"
azure_resource_group     = "atlas-example-rg"
azure_gateway_id         = "/subscriptions/11111111-2222-4333-8444-555555555555/resourceGroups/atlas-example-rg/providers/Microsoft.Network/virtualNetworkGateways/atlas-gateway"
azure_gateway_public_ips = ["192.0.2.10", "192.0.2.20"]
gcp_project_id           = "atlas-example-lab"
gcp_network_id           = "projects/atlas-example-lab/global/networks/atlas-vpc"
gcp_advertised_cidrs     = ["10.90.10.0/24"]
# gcp_gateway_public_ips is null in phase one; set verified assigned IPs in phase two.
# shared_keys is deliberately omitted; inject approved secrets securely.

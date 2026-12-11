# Gateway only, not a VPN connection; existing GatewaySubnet and compatible Standard public IP required. Verify SKU regional support, BGP settings and cost before use.
resource "azurerm_virtual_network_gateway" "example" {
  count               = var.enable_lab ? 1 : 0
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group
  type                = "Vpn"
  vpn_type            = "RouteBased"
  sku                 = var.sku
  active_active       = false
  bgp_enabled         = true
  ip_configuration {
    name                          = "primary"
    public_ip_address_id          = var.public_ip_id
    private_ip_address_allocation = "Dynamic"
    subnet_id                     = var.gateway_subnet_id
  }
  tags = var.tags
}

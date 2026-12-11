# Requires an existing VNet; explicit egress and NSG design are separate.
resource "azurerm_subnet" "example" {
  count                           = var.enable_lab ? 1 : 0
  name                            = var.name
  resource_group_name             = var.resource_group
  virtual_network_name            = var.vnet_name
  address_prefixes                = [var.cidr]
  default_outbound_access_enabled = false
}

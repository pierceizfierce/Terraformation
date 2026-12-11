# One direction only. Reciprocal peering and non-overlapping address spaces required. No gateway transit enabled.
resource "azurerm_virtual_network_peering" "example" {
  count                        = var.enable_lab ? 1 : 0
  name                         = var.name
  resource_group_name          = var.resource_group
  virtual_network_name         = var.vnet_name
  remote_virtual_network_id    = var.remote_vnet_id
  allow_virtual_network_access = true
  allow_forwarded_traffic      = false
  allow_gateway_transit        = false
  use_remote_gateways          = false
}

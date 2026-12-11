# Unassociated route table; next hop must be an authorized forwarding appliance with return path verified.
resource "azurerm_route_table" "example" {
  count                         = var.enable_lab ? 1 : 0
  name                          = var.name
  resource_group_name           = var.resource_group
  location                      = var.location
  bgp_route_propagation_enabled = true
  route {
    name                   = "hybrid-prefix"
    address_prefix         = var.destination_cidr
    next_hop_type          = "VirtualAppliance"
    next_hop_in_ip_address = var.next_hop_ip
  }
  tags = var.tags
}

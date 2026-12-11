# Dedicated RouteServerSubnet and approved Standard public IP are required by this resource. Public IP is for platform management, not a workload listener. No BGP peers, route propagation or branch-to-branch forwarding configured. Review route limits, ASNs, convergence and impact before associating peers.
resource "azurerm_route_server" "example" {
  count                            = var.enable_lab ? 1 : 0
  name                             = var.name
  resource_group_name              = var.resource_group
  location                         = var.location
  sku                              = "Standard"
  subnet_id                        = var.subnet_id
  public_ip_address_id             = var.public_ip_id
  branch_to_branch_traffic_enabled = false
  tags                             = var.tags
}

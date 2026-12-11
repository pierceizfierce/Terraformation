# Circuit definition only; illustrative carrier and peering location are not availability guarantees. Applying may incur charges. Confirm carrier service key handling, redundant circuits, private peering, gateway and BGP routing separately; never order for practice.
resource "azurerm_express_route_circuit" "example" {
  count                 = var.enable_lab ? 1 : 0
  name                  = var.name
  resource_group_name   = var.resource_group
  location              = var.location
  service_provider_name = var.provider_name
  peering_location      = var.peering_location
  bandwidth_in_mbps     = var.bandwidth_mbps
  sku {
    tier   = "Standard"
    family = "MeteredData"
  }
  allow_classic_operations = false
  tags                     = var.tags
}

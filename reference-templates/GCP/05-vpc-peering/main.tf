# One directional peering declaration; reciprocal configuration and nonoverlapping subnets required. Custom routes disabled.
resource "google_compute_network_peering" "example" {
  count                = var.enable_lab ? 1 : 0
  name                 = var.name
  network              = var.network
  peer_network         = var.peer_network
  import_custom_routes = false
  export_custom_routes = false
}

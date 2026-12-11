# Custom mode VPC with no default internet route; plan egress explicitly.
resource "google_compute_network" "example" {
  count                           = var.enable_lab ? 1 : 0
  name                            = var.name
  auto_create_subnetworks         = false
  routing_mode                    = var.routing_mode
  mtu                             = var.mtu
  delete_default_routes_on_create = true
}

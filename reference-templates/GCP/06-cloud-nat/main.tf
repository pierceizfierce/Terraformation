# Requires existing Cloud Router and selected subnetwork in same region/VPC. NAT is outbound translation, not ingress forwarding; requires applicable default internet route.
resource "google_compute_router_nat" "example" {
  count                              = var.enable_lab ? 1 : 0
  name                               = var.name
  router                             = var.router
  region                             = var.region
  nat_ip_allocate_option             = "AUTO_ONLY"
  source_subnetwork_ip_ranges_to_nat = "LIST_OF_SUBNETWORKS"
  subnetwork {
    name                    = var.subnetwork
    source_ip_ranges_to_nat = ["PRIMARY_IP_RANGE"]
  }
  log_config {
    enable = true
    filter = "ERRORS_ONLY"
  }
}

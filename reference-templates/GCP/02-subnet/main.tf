# Requires an existing VPC; flow logging and Private Google Access do not imply internet egress.
resource "google_compute_subnetwork" "example" {
  count                    = var.enable_lab ? 1 : 0
  name                     = var.name
  network                  = var.network
  region                   = var.region
  ip_cidr_range            = var.cidr
  private_ip_google_access = true
  log_config {
    aggregation_interval = "INTERVAL_5_SEC"
    flow_sampling        = 0.5
    metadata             = "INCLUDE_ALL_METADATA"
  }
}

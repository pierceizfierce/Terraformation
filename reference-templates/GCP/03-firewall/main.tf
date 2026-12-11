# Only tagged instances are targeted; hierarchical firewall policy may override this rule.
resource "google_compute_firewall" "example" {
  count         = var.enable_lab ? 1 : 0
  name          = var.name
  network       = var.network
  direction     = "INGRESS"
  priority      = var.priority
  source_ranges = [var.source_cidr]
  target_tags   = [var.target_tag]
  allow {
    protocol = "tcp"
    ports    = [tostring(var.port)]
  }
  log_config { metadata = "INCLUDE_ALL_METADATA" }
}

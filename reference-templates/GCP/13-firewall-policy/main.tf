# Global network firewall policy container only. Add explicit approved rules and associate with intended VPC after reviewing hierarchical rules, implied rules, ordering, logging and connectivity.
resource "google_compute_network_firewall_policy" "example" {
  count       = var.enable_lab ? 1 : 0
  name        = var.name
  description = "Reviewed global network firewall policy container"
}

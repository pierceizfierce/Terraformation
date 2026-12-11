# Consumer PSC endpoint to existing producer service attachment and reserved internal IP. Producer acceptance, service authentication, DNS, routing and firewall review required; no global access.
resource "google_compute_forwarding_rule" "example" {
  count                   = var.enable_lab ? 1 : 0
  name                    = var.name
  region                  = var.region
  network                 = var.network
  subnetwork              = var.subnetwork
  ip_address              = var.address
  target                  = var.service_attachment
  load_balancing_scheme   = ""
  allow_psc_global_access = false
}

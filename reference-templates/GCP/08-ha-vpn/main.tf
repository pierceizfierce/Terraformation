# HA VPN gateway only; no tunnels or BGP sessions. Deploy redundant tunnels, peer gateway and Cloud Router interfaces separately using approved secrets and topology. Gateway is billable once applied.
resource "google_compute_ha_vpn_gateway" "example" {
  count      = var.enable_lab ? 1 : 0
  name       = var.name
  network    = var.network
  region     = var.region
  stack_type = "IPV4_ONLY"
}

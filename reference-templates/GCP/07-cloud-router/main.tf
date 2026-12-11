# Router only, not BGP peer or VPN tunnel. Confirm ASN, route advertisement and IP overlap with hybrid peer.
resource "google_compute_router" "example" {
  count   = var.enable_lab ? 1 : 0
  name    = var.name
  network = var.network
  region  = var.region
  bgp {
    asn            = var.asn
    advertise_mode = "DEFAULT"
  }
}

# Partner VLAN attachment only. Carrier provisioning, second attachment in another edge domain, pairing key handling, BGP and MTU validation are separate. Do not pre-activate or share pairing key here; applying can incur charges.
resource "google_compute_interconnect_attachment" "example" {
  count                    = var.enable_lab ? 1 : 0
  name                     = var.name
  region                   = var.region
  router                   = var.router_id
  type                     = "PARTNER"
  edge_availability_domain = "AVAILABILITY_DOMAIN_1"
  admin_enabled            = false
  mtu                      = 1440
  description              = "Partner Interconnect attachment, not pre-activated"
}

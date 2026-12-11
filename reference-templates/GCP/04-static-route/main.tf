# Targets tagged instances; requires a reachable forwarding appliance and verified return path.
resource "google_compute_route" "example" {
  count       = var.enable_lab ? 1 : 0
  name        = var.name
  network     = var.network
  dest_range  = var.destination_cidr
  next_hop_ip = var.next_hop_ip
  priority    = var.priority
  tags        = [var.target_tag]
}

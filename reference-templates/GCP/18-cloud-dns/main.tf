# Private DNS zone visible to one approved VPC. Add managed record sets and forwarding/peering separately, review DNS namespace conflicts.
resource "google_dns_managed_zone" "example" {
  count       = var.enable_lab ? 1 : 0
  name        = var.name
  dns_name    = var.dns_name
  description = "Private DNS reference zone"
  visibility  = "private"
  private_visibility_config {
    networks { network_url = var.network }
  }
  labels = { managed_by = "terraform", environment = "lab" }
}

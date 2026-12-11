# Private forwarding zone for one suffix and two approved reachable on-premises resolvers. Verify routes/return to Cloud DNS forwarding source range, firewall TCP/UDP 53 and no forwarding loops. No root-zone forwarding.
resource "google_dns_managed_zone" "example" {
  count       = var.enable_lab ? 1 : 0
  name        = var.name
  dns_name    = var.dns_name
  description = "Forward one hybrid DNS suffix to approved resolvers"
  visibility  = "private"
  private_visibility_config {
    networks { network_url = var.network }
  }
  forwarding_config {
    target_name_servers {
      ipv4_address    = var.resolver_a
      forwarding_path = "private"
    }
    target_name_servers {
      ipv4_address    = var.resolver_b
      forwarding_path = "private"
    }
  }
  labels = { managed_by = "terraform", environment = "lab" }
}

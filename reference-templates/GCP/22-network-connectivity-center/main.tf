# Hub container only; no VPC or hybrid spoke, route exchange or branch transit enabled. Review overlap, route propagation, hub topology, IAM and cost before attaching spokes.
resource "google_network_connectivity_hub" "example" {
  count       = var.enable_lab ? 1 : 0
  name        = var.name
  description = "Hybrid connectivity hub; attach approved spokes separately"
  labels      = { managed_by = "terraform", environment = "lab" }
}

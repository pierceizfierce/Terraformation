# Requires two approved nonoverlapping VPCs; creates requester-side connection only. Peering is not transitive.
resource "aws_vpc_peering_connection" "example" {
  count       = var.enable_lab ? 1 : 0
  vpc_id      = var.vpc_id
  peer_vpc_id = var.peer_vpc_id
  # Acceptance, routing and DNS settings are intentionally separate.
  auto_accept = false
  tags        = merge(var.tags, { Name = var.name })
}

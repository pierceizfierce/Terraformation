# Dedicated connection order only, not a working circuit. Location is a documented illustrative facility code, not a reserved resource. Verify carrier/cross-connect, LOA, approvals, pricing, redundant path and separate private VIF/BGP. No actual order in this reference.
resource "aws_dx_connection" "example" {
  count     = var.enable_lab ? 1 : 0
  name      = var.name
  location  = var.location
  bandwidth = var.bandwidth
  # Actual application orders a dedicated physical connection; never apply for practice.
  tags = var.tags
}

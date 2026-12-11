# Do not mix inline and standalone security-group rule management. Attach only after reviewing existing policy.
resource "aws_security_group" "example" {
  count       = var.enable_lab ? 1 : 0
  name        = var.name
  description = "Restricted application ingress"
  vpc_id      = var.vpc_id
  ingress {
    description = "Approved application clients"
    from_port   = var.port
    to_port     = var.port
    protocol    = "tcp"
    cidr_blocks = [var.source_cidr]
  }
  # No egress block: Terraform removes the default allow-all egress for a new group.
  tags = var.tags
}

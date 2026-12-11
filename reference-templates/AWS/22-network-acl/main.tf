# Unassociated ACL with default deny. Stateful security groups still apply. No DNS, management, health checks or initiated egress permitted by this example. Inventory every traffic dependency and return path before association; can disrupt all affected subnet workloads.
resource "aws_network_acl" "example" {
  count  = var.enable_lab ? 1 : 0
  vpc_id = var.vpc_id
  # Stateless ACL: explicitly allow client HTTPS and response ephemeral ports.
  ingress {
    rule_no    = 100
    protocol   = "6"
    action     = "allow"
    cidr_block = var.client_cidr
    from_port  = 443
    to_port    = 443
  }
  egress {
    rule_no    = 100
    protocol   = "6"
    action     = "allow"
    cidr_block = var.client_cidr
    from_port  = 1024
    to_port    = 65535
  }
  tags = merge(var.tags, { Name = var.name })
}

# Requires an existing VPC and a nonoverlapping subnet; public IPv4 assignment is disabled.
resource "aws_subnet" "example" {
  count                           = var.enable_lab ? 1 : 0
  vpc_id                          = var.vpc_id
  cidr_block                      = var.cidr
  availability_zone               = var.availability_zone
  map_public_ip_on_launch         = false
  assign_ipv6_address_on_creation = false
  tags                            = merge(var.tags, { Name = var.name })
}

# Creates an unassociated route table. Confirm TGW attachment, return routing and CIDR overlap before associating a subnet.
resource "aws_route_table" "example" {
  count  = var.enable_lab ? 1 : 0
  vpc_id = var.vpc_id
  route {
    cidr_block         = var.destination_cidr
    transit_gateway_id = var.transit_gateway_id
  }
  tags = merge(var.tags, { Name = var.name })
}

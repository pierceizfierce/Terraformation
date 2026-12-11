# Requires existing Elastic IP and public subnet with internet gateway route. No route association; incurs charges when applied.
resource "aws_nat_gateway" "example" {
  count             = var.enable_lab ? 1 : 0
  allocation_id     = var.allocation_id
  subnet_id         = var.subnet_id
  connectivity_type = "public"
  tags              = merge(var.tags, { Name = var.name })
}

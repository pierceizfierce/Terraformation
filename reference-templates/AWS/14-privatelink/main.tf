# Existing private subnet and approved endpoint SG allowing only authorized clients on service port. Verify private DNS and service-specific endpoint policy and IAM before use; SSM commonly needs additional endpoints.
resource "aws_vpc_endpoint" "example" {
  count               = var.enable_lab ? 1 : 0
  vpc_id              = var.vpc_id
  service_name        = var.service_name
  vpc_endpoint_type   = "Interface"
  subnet_ids          = [var.subnet_id]
  security_group_ids  = [var.security_group_id]
  private_dns_enabled = true
  tags                = merge(var.tags, { Name = var.name })
}

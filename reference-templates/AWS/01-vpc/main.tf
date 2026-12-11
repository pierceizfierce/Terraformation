# A VPC alone does not create internet gateways or public subnets.
resource "aws_vpc" "example" {
  count                = var.enable_lab ? 1 : 0
  cidr_block           = var.cidr
  enable_dns_support   = var.dns_support
  enable_dns_hostnames = var.dns_hostnames
  instance_tenancy     = var.tenancy
  tags                 = merge(var.tags, { Name = var.name })
}

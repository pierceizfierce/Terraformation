# Creates TGW only; explicitly approve attachments, route tables, propagation and segmentation. AWS ASN must be private and unique in your design.
resource "aws_ec2_transit_gateway" "example" {
  count                           = var.enable_lab ? 1 : 0
  description                     = var.name
  amazon_side_asn                 = var.asn
  auto_accept_shared_attachments  = "disable"
  default_route_table_association = "disable"
  default_route_table_propagation = "disable"
  vpn_ecmp_support                = "enable"
  dns_support                     = "enable"
  tags                            = merge(var.tags, { Name = var.name })
}

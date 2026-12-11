# Private hosted zone, existing approved VPC. Plan record ownership, forwarding and negative-cache impact; never use an unowned production domain.
resource "aws_route53_zone" "example" {
  count   = var.enable_lab ? 1 : 0
  name    = var.name
  comment = "Private DNS reference zone"
  vpc {
    vpc_id     = var.vpc_id
    vpc_region = var.region
  }
  force_destroy = false
  tags          = var.tags
}

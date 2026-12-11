# Internal ALB only; existing subnets in two AZs and approved SG. Add HTTPS listener, certificate, target group, health checks and log delivery separately. No public listener created.
resource "aws_lb" "example" {
  count                      = var.enable_lab ? 1 : 0
  name                       = var.name
  internal                   = true
  load_balancer_type         = "application"
  subnets                    = [var.subnet_a, var.subnet_b]
  security_groups            = [var.security_group_id]
  enable_deletion_protection = true
  drop_invalid_header_fields = true
  tags                       = var.tags
}

# Existing encrypted log group with reviewed retention and scoped delivery role required. Metadata only, not packet payloads or definitive reachability; control costs and access.
resource "aws_flow_log" "example" {
  count                    = var.enable_lab ? 1 : 0
  vpc_id                   = var.vpc_id
  traffic_type             = "ALL"
  log_destination_type     = "cloud-watch-logs"
  log_destination          = var.log_group_arn
  iam_role_arn             = var.iam_role_arn
  max_aggregation_interval = 60
  tags                     = merge(var.tags, { Name = var.name })
}

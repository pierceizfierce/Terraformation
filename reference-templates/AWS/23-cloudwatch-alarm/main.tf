# Existing ALB and target group dimension suffixes and approved SNS topic required. No remediation action; missing telemetry is not healthy. Review alert tuning, IAM, costs and notification routing.
resource "aws_cloudwatch_metric_alarm" "example" {
  count               = var.enable_lab ? 1 : 0
  alarm_name          = var.name
  alarm_description   = "Unhealthy ALB target count per approved target group"
  namespace           = "AWS/ApplicationELB"
  metric_name         = "UnHealthyHostCount"
  statistic           = "Maximum"
  period              = 60
  evaluation_periods  = 3
  datapoints_to_alarm = 2
  threshold           = 1
  comparison_operator = "GreaterThanOrEqualToThreshold"
  treat_missing_data  = "missing"
  dimensions          = { LoadBalancer = var.load_balancer_dimension, TargetGroup = var.target_group_dimension }
  alarm_actions       = [var.notification_arn]
  ok_actions          = [var.notification_arn]
  tags                = var.tags
}

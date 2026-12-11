# Existing Standard Load Balancer and approved action group required. Aggregate probe availability, not per-backend reachability. Confirm metric availability and dimensions; missing data needs separate monitoring. No remediation.
resource "azurerm_monitor_metric_alert" "example" {
  count               = var.enable_lab ? 1 : 0
  name                = var.name
  resource_group_name = var.resource_group
  scopes              = [var.load_balancer_id]
  description         = "Low average health probe availability"
  severity            = 2
  frequency           = "PT1M"
  window_size         = "PT5M"
  auto_mitigate       = true
  criteria {
    metric_namespace = "Microsoft.Network/loadBalancers"
    metric_name      = "DipAvailability"
    aggregation      = "Average"
    operator         = "LessThan"
    threshold        = 95
  }
  action { action_group_id = var.action_group_id }
  tags = var.tags
}

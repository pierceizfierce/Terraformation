# VPC Flow Logs over one approved Cloud VPN tunnel, using Network Management API. Review existing subnet logging to avoid duplicate cost, configure restricted Log Router storage and retention; sampled metadata is not packet capture.
resource "google_network_management_vpc_flow_logs_config" "example" {
  count                   = var.enable_lab ? 1 : 0
  vpc_flow_logs_config_id = var.name
  location                = "global"
  vpn_tunnel              = var.vpn_tunnel
  state                   = "ENABLED"
  aggregation_interval    = "INTERVAL_5_SEC"
  flow_sampling           = 0.5
  metadata                = "EXCLUDE_ALL_METADATA"
}

# Regional internal Application Load Balancer backend service only. Existing compatible regional health check, named HTTPS port, instance group and reviewed backend TLS/firewall required. Add URL map, HTTPS proxy, certificate, forwarding rule and proxy-only subnet separately.
resource "google_compute_region_backend_service" "example" {
  count                           = var.enable_lab ? 1 : 0
  name                            = var.name
  region                          = var.region
  load_balancing_scheme           = "INTERNAL_MANAGED"
  protocol                        = "HTTPS"
  port_name                       = var.port_name
  health_checks                   = [var.health_check]
  locality_lb_policy              = "ROUND_ROBIN"
  timeout_sec                     = 30
  connection_draining_timeout_sec = 30
  backend {
    group           = var.instance_group
    balancing_mode  = "UTILIZATION"
    max_utilization = 0.8
    capacity_scaler = 1.0
  }
  log_config {
    enable      = true
    sample_rate = 0.5
  }
}

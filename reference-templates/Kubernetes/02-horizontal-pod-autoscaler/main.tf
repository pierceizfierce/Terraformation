# Existing deployment with CPU requests, functioning metrics API, approved resource quotas and capacity needed. No competing replica controller or manual scaling. Verify scaling events and application SLO; bounded lab targets only.
resource "kubernetes_horizontal_pod_autoscaler_v2" "example" {
  count = var.enable_lab ? 1 : 0
  metadata {
    name      = var.name
    namespace = var.namespace
  }
  spec {
    min_replicas = var.min_replicas
    max_replicas = var.max_replicas
    scale_target_ref {
      api_version = "apps/v1"
      kind        = "Deployment"
      name        = var.deployment
    }
    metric {
      type = "Resource"
      resource {
        name = "cpu"
        target {
          type                = "Utilization"
          average_utilization = var.target_cpu
        }
      }
    }
  }
  lifecycle {
    precondition {
      condition     = var.min_replicas <= var.max_replicas
      error_message = "Minimum must not exceed maximum."
    }
  }
}

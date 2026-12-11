# Namespace quota enforces new admission limits; does not evict existing pods or guarantee capacity. Set requests/limits, LimitRange and HPA capacity with workload owners; changing quota can block new deployments.
resource "kubernetes_resource_quota_v1" "example" {
  count = var.enable_lab ? 1 : 0
  metadata {
    name      = var.name
    namespace = var.namespace
  }
  spec {
    hard = {
      "pods"                   = "20"
      "requests.cpu"           = "4"
      "requests.memory"        = "8Gi"
      "limits.cpu"             = "8"
      "limits.memory"          = "16Gi"
      "persistentvolumeclaims" = "5"
      "requests.storage"       = "50Gi"
    }
  }
}

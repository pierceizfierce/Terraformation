# Targets only labelled service workload, assumes >=2 healthy replicas for maintenance. PDB protects supported voluntary evictions, not every outage or deployment rollout. Review selector, HPA bounds and drain behavior before use.
resource "kubernetes_pod_disruption_budget_v1" "example" {
  count = var.enable_lab ? 1 : 0
  metadata {
    name      = var.name
    namespace = var.namespace
  }
  spec {
    min_available = "1"
    selector { match_labels = { app = var.app_label } }
  }
}

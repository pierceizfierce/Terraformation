mock_provider "kubernetes" {}
variables {
  connection = { kubeconfig_path = "tests/mock-context.yaml", context = "atlas-lab" }

}
run "clusterip_default" {
  command = plan
  assert {
    condition     = kubernetes_service_v1.web.spec[0].type == "ClusterIP"
    error_message = "Internal ClusterIP must be the default."
  }
}
run "aks_internal_lb" {
  command = plan
  variables { exposure = { type = "LoadBalancer", platform = "aks", acknowledge = true, approved_sources = ["10.60.0.0/24"] } }
  assert {
    condition     = kubernetes_service_v1.web.metadata[0].annotations["service.beta.kubernetes.io/azure-load-balancer-internal"] == "true"
    error_message = "AKS internal annotation required."
  }
}
run "gke_internal_lb" {
  command = plan
  variables { exposure = { type = "LoadBalancer", platform = "gke", acknowledge = true, approved_sources = ["10.60.0.0/24"] } }
  assert {
    condition     = kubernetes_service_v1.web.metadata[0].annotations["networking.gke.io/load-balancer-type"] == "Internal"
    error_message = "GKE internal annotation required."
  }
}
run "reject_unapproved_nodeport" {
  command = plan
  variables { exposure = { type = "NodePort" } }
  expect_failures = [var.exposure]
}
run "reject_any_source_lb" {
  command = plan
  variables { exposure = { type = "LoadBalancer", platform = "aks", acknowledge = true, approved_sources = ["0.0.0.0/0"] } }
  expect_failures = [var.exposure]
}
run "reject_noncanonical_default_range" {
  command = plan
  variables { exposure = { type = "LoadBalancer", platform = "gke", acknowledge = true, approved_sources = ["0.0.0.1/0"] } }
  expect_failures = [var.exposure]
}

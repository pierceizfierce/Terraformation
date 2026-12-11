mock_provider "kubernetes" {}
variables {
  connection = { kubeconfig_path = "tests/mock-context.yaml", context = "atlas-lab" }

  ingress_class                   = "atlas-internal"
  tls_secret_name                 = "atlas-web-tls"
  acknowledge_controller_exposure = true
}
run "tls_ingress" {
  command = plan
  assert {
    condition     = kubernetes_ingress_v1.web.spec[0].tls[0].secret_name == "atlas-web-tls" && kubernetes_ingress_v1.web.spec[0].ingress_class_name == "atlas-internal"
    error_message = "Expected explicit TLS secret and ingress class."
  }
}
run "reject_unapproved_exposure" {
  command = plan
  variables { acknowledge_controller_exposure = false }
  expect_failures = [var.acknowledge_controller_exposure]
}
run "reject_insecure_context" {
  command = plan
  variables { connection = { kubeconfig_path = "tests/mock-insecure-context.yaml", context = "atlas-lab" } }
  expect_failures = [var.connection]
}

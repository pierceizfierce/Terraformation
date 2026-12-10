mock_provider "kubernetes" {}
variables {
  connection            = { kubeconfig_path = "tests/mock-context.yaml", context = "atlas-lab" }
  acknowledge_isolation = true
}
run "scoped_policy" {
  command = plan
  assert {
    condition     = contains(kubernetes_network_policy_v1.web.spec[0].policy_types, "Ingress") && !contains(kubernetes_network_policy_v1.web.spec[0].policy_types, "Egress")
    error_message = "Ingress only, not unrestricted egress changes."
  }
}
run "reject_unapproved" {
  command = plan
  variables { acknowledge_isolation = false }
  expect_failures = [var.acknowledge_isolation]
}

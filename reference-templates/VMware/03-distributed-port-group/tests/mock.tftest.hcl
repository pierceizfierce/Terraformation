# Synthetic unused values for mock provider only.
variables {
  vsphere_user     = "mock-only-unused"
  vsphere_password = "mock-only-unused"
}
mock_provider "vsphere" {}
run "disabled_by_default" {
  command = plan
  assert {
    condition     = length(vsphere_distributed_port_group.example) == 0
    error_message = "Default must not create resources."
  }
}
run "approved_mock_plan" {
  command = plan
  variables { enable_lab = true }
  assert {
    condition     = length(vsphere_distributed_port_group.example) == 1
    error_message = "Expected exactly one resource in mock plan."
  }
}

run "healthy" {
  command = plan
  variables {
    evidence = {
      missing_vlans     = 0
      native_vlan_match = true
      unexpected_vlans  = 0
    }
  }
  assert {
    condition     = alltrue(values(output.acceptance))
    error_message = "Passing fixture should satisfy each criterion."
  }
}

run "unhealthy" {
  command = plan
  variables {
    evidence = {
      missing_vlans     = 3
      native_vlan_match = false
      unexpected_vlans  = 1
    }
  }
  expect_failures = [output.acceptance]
}

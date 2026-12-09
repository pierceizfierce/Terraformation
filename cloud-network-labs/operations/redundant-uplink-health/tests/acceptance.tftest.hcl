run "healthy" {
  command = plan
  variables {
    evidence = {
      active_uplinks           = 2
      lacp_consistent          = true
      unexpected_blocked_ports = 0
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
      active_uplinks           = 1
      lacp_consistent          = false
      unexpected_blocked_ports = 2
    }
  }
  expect_failures = [output.acceptance]
}

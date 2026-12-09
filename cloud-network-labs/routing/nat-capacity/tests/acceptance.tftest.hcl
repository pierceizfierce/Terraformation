run "healthy" {
  command = plan
  variables {
    evidence = {
      port_utilization_pct = 45
      allocation_failures  = 0
      logging_enabled      = true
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
      port_utilization_pct = 95
      allocation_failures  = 8
      logging_enabled      = false
    }
  }
  expect_failures = [output.acceptance]
}

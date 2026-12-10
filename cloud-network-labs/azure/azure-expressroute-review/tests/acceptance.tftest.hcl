run "healthy" {
  command = plan
  variables {
    evidence = {
      active_paths         = 2
      bgp_established      = true
      peak_utilization_pct = 42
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
      active_paths         = 1
      bgp_established      = false
      peak_utilization_pct = 94
    }
  }
  expect_failures = [output.acceptance]
}

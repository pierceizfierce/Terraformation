run "healthy" {
  command = plan
  variables {
    evidence = {
      available_connections = 2
      bgp_established       = true
      peak_utilization_pct  = 55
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
      available_connections = 1
      bgp_established       = false
      peak_utilization_pct  = 90
    }
  }
  expect_failures = [output.acceptance]
}

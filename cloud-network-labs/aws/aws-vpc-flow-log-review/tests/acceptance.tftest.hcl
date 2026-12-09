run "healthy" {
  command = plan
  variables {
    evidence = {
      unlogged_vpcs     = 0
      delivery_failures = 0
      retention_days    = 90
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
      unlogged_vpcs     = 1
      delivery_failures = 2
      retention_days    = 7
    }
  }
  expect_failures = [output.acceptance]
}

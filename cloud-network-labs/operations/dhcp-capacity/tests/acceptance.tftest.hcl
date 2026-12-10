run "healthy" {
  command = plan
  variables {
    evidence = {
      pool_used_pct = 42
      decline_count = 0
      relay_healthy = true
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
      pool_used_pct = 93
      decline_count = 5
      relay_healthy = false
    }
  }
  expect_failures = [output.acceptance]
}

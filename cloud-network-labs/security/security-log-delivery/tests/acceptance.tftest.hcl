run "healthy" {
  command = plan
  variables {
    evidence = {
      delivery_lag_seconds = 12
      dropped_events       = 0
      encrypted_transport  = true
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
      delivery_lag_seconds = 500
      dropped_events       = 7
      encrypted_transport  = false
    }
  }
  expect_failures = [output.acceptance]
}

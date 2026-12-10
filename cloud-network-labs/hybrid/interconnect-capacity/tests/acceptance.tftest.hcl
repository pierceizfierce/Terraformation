run "healthy" {
  command = plan
  variables {
    evidence = {
      peak_utilization_pct = 46
      errored_seconds      = 0
      redundant_circuit    = true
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
      peak_utilization_pct = 97
      errored_seconds      = 5
      redundant_circuit    = false
    }
  }
  expect_failures = [output.acceptance]
}

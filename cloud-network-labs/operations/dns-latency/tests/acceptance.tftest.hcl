run "healthy" {
  command = plan
  variables {
    evidence = {
      p95_latency_ms         = 35
      timeout_count          = 0
      expected_answers_match = true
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
      p95_latency_ms         = 250
      timeout_count          = 3
      expected_answers_match = false
    }
  }
  expect_failures = [output.acceptance]
}

run "healthy" {
  command = plan
  variables {
    evidence = {
      rtt_ms    = 45
      loss_pct  = 0
      jitter_ms = 8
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
      rtt_ms    = 210
      loss_pct  = 5
      jitter_ms = 70
    }
  }
  expect_failures = [output.acceptance]
}

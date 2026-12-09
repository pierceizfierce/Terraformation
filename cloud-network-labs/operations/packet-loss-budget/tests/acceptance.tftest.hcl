run "healthy" {
  command = plan
  variables {
    evidence = {
      loss_pct  = 0
      jitter_ms = 5
      rtt_ms    = 40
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
      loss_pct  = 7
      jitter_ms = 48
      rtt_ms    = 350
    }
  }
  expect_failures = [output.acceptance]
}

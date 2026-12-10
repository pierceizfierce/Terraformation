run "healthy" {
  command = plan
  variables {
    evidence = {
      peak_utilization_pct = 57
      queue_drops          = 0
      link_up              = true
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
      peak_utilization_pct = 94
      queue_drops          = 17
      link_up              = false
    }
  }
  expect_failures = [output.acceptance]
}

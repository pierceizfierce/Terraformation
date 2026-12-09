run "healthy" {
  command = plan
  variables {
    evidence = {
      active_paths      = 2
      unhealthy_paths   = 0
      metric_consistent = true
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
      active_paths      = 1
      unhealthy_paths   = 1
      metric_consistent = false
    }
  }
  expect_failures = [output.acceptance]
}

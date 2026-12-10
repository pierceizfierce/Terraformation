run "healthy" {
  command = plan
  variables {
    evidence = {
      approval_present   = true
      monitoring_healthy = true
      rollback_ready     = true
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
      approval_present   = false
      monitoring_healthy = false
      rollback_ready     = false
    }
  }
  expect_failures = [output.acceptance]
}

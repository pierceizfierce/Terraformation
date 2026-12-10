run "healthy" {
  command = plan
  variables {
    evidence = {
      failed_required_paths = 0
      unexpected_paths      = 0
      evidence_complete     = true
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
      failed_required_paths = 2
      unexpected_paths      = 1
      evidence_complete     = false
    }
  }
  expect_failures = [output.acceptance]
}

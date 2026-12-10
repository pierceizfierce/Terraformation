run "healthy" {
  command = plan
  variables {
    evidence = {
      unauthorized_paths  = 0
      default_deny        = true
      exceptions_reviewed = true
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
      unauthorized_paths  = 2
      default_deny        = false
      exceptions_reviewed = false
    }
  }
  expect_failures = [output.acceptance]
}

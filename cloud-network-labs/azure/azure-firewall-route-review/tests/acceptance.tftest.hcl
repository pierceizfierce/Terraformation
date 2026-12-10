run "healthy" {
  command = plan
  variables {
    evidence = {
      bypass_routes    = 0
      asymmetric_paths = 0
      logging_enabled  = true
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
      bypass_routes    = 1
      asymmetric_paths = 2
      logging_enabled  = false
    }
  }
  expect_failures = [output.acceptance]
}

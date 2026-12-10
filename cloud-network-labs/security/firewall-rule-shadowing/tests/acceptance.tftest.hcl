run "healthy" {
  command = plan
  variables {
    evidence = {
      unintended_shadowed_rules = 0
      unowned_rules             = 0
      logging_enabled           = true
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
      unintended_shadowed_rules = 3
      unowned_rules             = 2
      logging_enabled           = false
    }
  }
  expect_failures = [output.acceptance]
}

run "healthy" {
  command = plan
  variables {
    evidence = {
      unapproved_destinations = 0
      egress_logging          = true
      unrestricted_rules      = 0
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
      unapproved_destinations = 3
      egress_logging          = false
      unrestricted_rules      = 1
    }
  }
  expect_failures = [output.acceptance]
}

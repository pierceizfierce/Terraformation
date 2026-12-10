run "healthy" {
  command = plan
  variables {
    evidence = {
      approved            = true
      overbroad_rules     = 0
      rollback_documented = true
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
      approved            = false
      overbroad_rules     = 1
      rollback_documented = false
    }
  }
  expect_failures = [output.acceptance]
}

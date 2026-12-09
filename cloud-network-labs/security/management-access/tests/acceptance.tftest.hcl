run "healthy" {
  command = plan
  variables {
    evidence = {
      public_admin_rules = 0
      ssh_enabled        = true
      legacy_protocols   = 0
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
      public_admin_rules = 2
      ssh_enabled        = false
      legacy_protocols   = 1
    }
  }
  expect_failures = [output.acceptance]
}

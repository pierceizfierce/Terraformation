run "healthy" {
  command = plan
  variables {
    evidence = {
      backup_age_hours    = 8
      restore_test_passed = true
      encrypted_backup    = true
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
      backup_age_hours    = 72
      restore_test_passed = false
      encrypted_backup    = false
    }
  }
  expect_failures = [output.acceptance]
}

run "healthy" {
  command = plan
  variables {
    evidence = {
      central_auth_healthy  = true
      break_glass_tested    = true
      shared_admin_accounts = 0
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
      central_auth_healthy  = false
      break_glass_tested    = false
      shared_admin_accounts = 2
    }
  }
  expect_failures = [output.acceptance]
}

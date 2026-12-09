run "healthy" {
  command = plan
  variables {
    evidence = {
      independent_paths        = 2
      single_points_of_failure = 0
      failover_verified        = true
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
      independent_paths        = 1
      single_points_of_failure = 2
      failover_verified        = false
    }
  }
  expect_failures = [output.acceptance]
}

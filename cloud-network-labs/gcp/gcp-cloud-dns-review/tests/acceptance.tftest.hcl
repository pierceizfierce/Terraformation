run "healthy" {
  command = plan
  variables {
    evidence = {
      wrong_answers         = 0
      failed_queries        = 0
      private_zone_verified = true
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
      wrong_answers         = 2
      failed_queries        = 4
      private_zone_verified = false
    }
  }
  expect_failures = [output.acceptance]
}

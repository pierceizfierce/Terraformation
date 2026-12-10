run "healthy" {
  command = plan
  variables {
    evidence = {
      healthy_targets     = 3
      unhealthy_targets   = 0
      cross_zone_reviewed = true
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
      healthy_targets     = 1
      unhealthy_targets   = 2
      cross_zone_reviewed = false
    }
  }
  expect_failures = [output.acceptance]
}

run "healthy" {
  command = plan
  variables {
    evidence = {
      missing_routes        = 0
      conflicting_routes    = 0
      approved_transit_only = true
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
      missing_routes        = 4
      conflicting_routes    = 2
      approved_transit_only = false
    }
  }
  expect_failures = [output.acceptance]
}

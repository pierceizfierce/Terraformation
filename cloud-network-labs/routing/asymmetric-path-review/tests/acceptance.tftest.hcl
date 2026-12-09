run "healthy" {
  command = plan
  variables {
    evidence = {
      forward_return_match  = true
      untracked_sessions    = 0
      reverse_route_present = true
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
      forward_return_match  = false
      untracked_sessions    = 4
      reverse_route_present = false
    }
  }
  expect_failures = [output.acceptance]
}

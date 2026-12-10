run "healthy" {
  command = plan
  variables {
    evidence = {
      wrong_next_hops     = 0
      blackhole_routes    = 0
      inspection_required = true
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
      wrong_next_hops     = 2
      blackhole_routes    = 1
      inspection_required = false
    }
  }
  expect_failures = [output.acceptance]
}

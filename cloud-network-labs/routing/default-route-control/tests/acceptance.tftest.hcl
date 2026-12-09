run "healthy" {
  command = plan
  variables {
    evidence = {
      default_routes     = 1
      approved_next_hop  = true
      blackhole_defaults = 0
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
      default_routes     = 2
      approved_next_hop  = false
      blackhole_defaults = 1
    }
  }
  expect_failures = [output.acceptance]
}

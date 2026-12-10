run "healthy" {
  command = plan
  variables {
    evidence = {
      unexpected_propagations    = 0
      blackhole_routes           = 0
      isolated_environment_paths = 0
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
      unexpected_propagations    = 2
      blackhole_routes           = 1
      isolated_environment_paths = 2
    }
  }
  expect_failures = [output.acceptance]
}

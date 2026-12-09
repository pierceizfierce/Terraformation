run "healthy" {
  command = plan
  variables {
    evidence = {
      forwarder_reachable = true
      wrong_view_answers  = 0
      resolver_loops      = 0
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
      forwarder_reachable = false
      wrong_view_answers  = 1
      resolver_loops      = 1
    }
  }
  expect_failures = [output.acceptance]
}

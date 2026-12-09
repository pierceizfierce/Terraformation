run "healthy" {
  command = plan
  variables {
    evidence = {
      offset_ms         = 12
      synchronized      = true
      reachable_sources = 3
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
      offset_ms         = 500
      synchronized      = false
      reachable_sources = 1
    }
  }
  expect_failures = [output.acceptance]
}

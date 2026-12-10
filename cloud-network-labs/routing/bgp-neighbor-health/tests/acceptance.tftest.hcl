run "healthy" {
  command = plan
  variables {
    evidence = {
      established_peers = 2
      flaps             = 0
      accepted_prefixes = 12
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
      established_peers = 1
      flaps             = 3
      accepted_prefixes = 0
    }
  }
  expect_failures = [output.acceptance]
}

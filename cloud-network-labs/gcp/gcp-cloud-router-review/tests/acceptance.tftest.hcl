run "healthy" {
  command = plan
  variables {
    evidence = {
      established_peers   = 2
      missing_prefixes    = 0
      unexpected_prefixes = 0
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
      established_peers   = 1
      missing_prefixes    = 3
      unexpected_prefixes = 2
    }
  }
  expect_failures = [output.acceptance]
}

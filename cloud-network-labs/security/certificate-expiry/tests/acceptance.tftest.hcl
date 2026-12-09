run "healthy" {
  command = plan
  variables {
    evidence = {
      days_remaining = 65
      chain_valid    = true
      hostname_match = true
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
      days_remaining = 7
      chain_valid    = false
      hostname_match = false
    }
  }
  expect_failures = [output.acceptance]
}

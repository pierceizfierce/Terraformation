run "healthy" {
  command = plan
  variables {
    evidence = {
      advertised_prefixes  = 32
      prefix_limit_enabled = true
      unexpected_prefixes  = 0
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
      advertised_prefixes  = 101
      prefix_limit_enabled = false
      unexpected_prefixes  = 2
    }
  }
  expect_failures = [output.acceptance]
}

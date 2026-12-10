run "healthy" {
  command = plan
  variables {
    evidence = {
      resolver_addresses = 2
      failed_queries     = 0
      forwarding_loop    = false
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
      resolver_addresses = 1
      failed_queries     = 3
      forwarding_loop    = true
    }
  }
  expect_failures = [output.acceptance]
}

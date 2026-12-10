run "healthy" {
  command = plan
  variables {
    evidence = {
      missing_return_rules   = 0
      unexpected_allow_count = 0
      rule_order_verified    = true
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
      missing_return_rules   = 1
      unexpected_allow_count = 2
      rule_order_verified    = false
    }
  }
  expect_failures = [output.acceptance]
}

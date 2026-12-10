run "healthy" {
  command = plan
  variables {
    evidence = {
      public_fallback     = false
      policy_reviewed     = true
      private_dns_enabled = true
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
      public_fallback     = true
      policy_reviewed     = false
      private_dns_enabled = false
    }
  }
  expect_failures = [output.acceptance]
}

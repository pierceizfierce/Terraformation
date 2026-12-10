run "healthy" {
  command = plan
  variables {
    evidence = {
      private_resolution = true
      public_fallback    = false
      approved_endpoint  = true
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
      private_resolution = false
      public_fallback    = true
      approved_endpoint  = false
    }
  }
  expect_failures = [output.acceptance]
}

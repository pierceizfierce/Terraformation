run "healthy" {
  command = plan
  variables {
    evidence = {
      approved_cipher    = true
      approved_integrity = true
      rekey_failures     = 0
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
      approved_cipher    = false
      approved_integrity = false
      rekey_failures     = 4
    }
  }
  expect_failures = [output.acceptance]
}

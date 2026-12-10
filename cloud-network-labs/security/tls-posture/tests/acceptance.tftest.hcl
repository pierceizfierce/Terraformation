run "healthy" {
  command = plan
  variables {
    evidence = {
      legacy_tls_enabled = false
      certificate_valid  = true
      weak_cipher_count  = 0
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
      legacy_tls_enabled = true
      certificate_valid  = false
      weak_cipher_count  = 2
    }
  }
  expect_failures = [output.acceptance]
}

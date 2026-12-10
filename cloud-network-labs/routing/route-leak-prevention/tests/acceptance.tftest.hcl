run "healthy" {
  command = plan
  variables {
    evidence = {
      unexpected_asns            = 0
      unexpected_external_routes = 0
      export_filter_enabled      = true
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
      unexpected_asns            = 1
      unexpected_external_routes = 3
      export_filter_enabled      = false
    }
  }
  expect_failures = [output.acceptance]
}

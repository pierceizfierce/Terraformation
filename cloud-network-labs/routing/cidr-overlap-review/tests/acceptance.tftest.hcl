run "healthy" {
  command = plan
  variables {
    evidence = {
      overlap_count          = 0
      invalid_cidrs          = 0
      documented_allocations = true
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
      overlap_count          = 2
      invalid_cidrs          = 1
      documented_allocations = false
    }
  }
  expect_failures = [output.acceptance]
}

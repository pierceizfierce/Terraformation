run "healthy" {
  command = plan
  variables {
    evidence = {
      convergence_seconds = 8
      lost_prefixes       = 0
      stable_neighbors    = 2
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
      convergence_seconds = 45
      lost_prefixes       = 3
      stable_neighbors    = 1
    }
  }
  expect_failures = [output.acceptance]
}

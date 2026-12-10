run "healthy" {
  command = plan
  variables {
    evidence = {
      healthy_backends    = 3
      probe_failures      = 0
      probe_path_approved = true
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
      healthy_backends    = 1
      probe_failures      = 5
      probe_path_approved = false
    }
  }
  expect_failures = [output.acceptance]
}

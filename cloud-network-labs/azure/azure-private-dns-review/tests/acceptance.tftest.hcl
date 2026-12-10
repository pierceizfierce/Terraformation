run "healthy" {
  command = plan
  variables {
    evidence = {
      unlinked_vnets     = 0
      wrong_answers      = 0
      private_resolution = true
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
      unlinked_vnets     = 2
      wrong_answers      = 1
      private_resolution = false
    }
  }
  expect_failures = [output.acceptance]
}

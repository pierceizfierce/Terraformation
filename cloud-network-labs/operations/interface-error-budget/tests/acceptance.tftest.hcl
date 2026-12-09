run "healthy" {
  command = plan
  variables {
    evidence = {
      crc_delta     = 0
      discard_delta = 2
      link_flaps    = 0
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
      crc_delta     = 8
      discard_delta = 38
      link_flaps    = 3
    }
  }
  expect_failures = [output.acceptance]
}

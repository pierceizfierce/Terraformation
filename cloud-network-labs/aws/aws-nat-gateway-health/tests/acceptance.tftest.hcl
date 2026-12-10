run "healthy" {
  command = plan
  variables {
    evidence = {
      error_port_allocations = 0
      packet_drop_count      = 0
      available_gateways     = 2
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
      error_port_allocations = 14
      packet_drop_count      = 11
      available_gateways     = 1
    }
  }
  expect_failures = [output.acceptance]
}

run "healthy" {
  command = plan
  variables {
    evidence = {
      connected_peerings       = 2
      overlapping_networks     = 0
      gateway_transit_reviewed = true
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
      connected_peerings       = 1
      overlapping_networks     = 1
      gateway_transit_reviewed = false
    }
  }
  expect_failures = [output.acceptance]
}

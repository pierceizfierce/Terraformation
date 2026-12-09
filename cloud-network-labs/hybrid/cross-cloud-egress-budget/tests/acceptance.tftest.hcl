run "healthy" {
  command = plan
  variables {
    evidence = {
      daily_gib               = 38
      unexpected_public_flows = 0
      flow_inventory_complete = true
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
      daily_gib               = 160
      unexpected_public_flows = 2
      flow_inventory_complete = false
    }
  }
  expect_failures = [output.acceptance]
}

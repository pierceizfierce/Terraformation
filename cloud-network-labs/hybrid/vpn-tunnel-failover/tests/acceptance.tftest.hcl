run "healthy" {
  command = plan
  variables {
    evidence = {
      active_tunnels        = 2
      route_failover_tested = true
      packet_loss_pct       = 0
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
      active_tunnels        = 1
      route_failover_tested = false
      packet_loss_pct       = 8
    }
  }
  expect_failures = [output.acceptance]
}

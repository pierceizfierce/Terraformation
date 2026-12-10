run "healthy" {
  command = plan
  variables {
    evidence = {
      active_tunnels          = 2
      packet_loss_pct         = 0
      route_failover_verified = true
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
      active_tunnels          = 1
      packet_loss_pct         = 6
      route_failover_verified = false
    }
  }
  expect_failures = [output.acceptance]
}

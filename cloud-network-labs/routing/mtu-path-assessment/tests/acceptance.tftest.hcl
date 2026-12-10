run "healthy" {
  command = plan
  variables {
    evidence = {
      path_mtu_bytes          = 1500
      fragmentation_drops     = 0
      icmp_feedback_available = true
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
      path_mtu_bytes          = 1280
      fragmentation_drops     = 9
      icmp_feedback_available = false
    }
  }
  expect_failures = [output.acceptance]
}

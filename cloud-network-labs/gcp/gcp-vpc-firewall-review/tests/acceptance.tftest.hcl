run "healthy" {
  command = plan
  variables {
    evidence = {
      public_admin_rules       = 0
      unapproved_ingress_rules = 0
      review_complete          = true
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
      public_admin_rules       = 1
      unapproved_ingress_rules = 2
      review_complete          = false
    }
  }
  expect_failures = [output.acceptance]
}

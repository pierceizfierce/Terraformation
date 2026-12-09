# Terraform substitutes a simulated NSX provider. No real NSX API calls.
mock_provider "nsxt" {
  override_during = plan
}

run "isolated_three_tier" {
  command = plan

  variables {
    approve_lab_plan = true
  }

  assert {
    condition     = length(nsxt_policy_segment.tier) == 3
    error_message = "Expected exactly three application segments."
  }

  assert {
    condition     = one(nsxt_policy_segment.tier["web"].subnet).cidr == "10.70.10.1/24"
    error_message = "Web gateway must derive from its subnet."
  }

  assert {
    condition     = !var.enable_tier0_uplink && length(nsxt_policy_tier1_gateway.lab.route_advertisement_types) == 0
    error_message = "Default lab must not advertise routes upstream."
  }

  assert {
    condition     = nsxt_policy_security_policy.application.stateful && nsxt_policy_security_policy.application.tcp_strict
    error_message = "DFW must be stateful and enforce TCP handshake."
  }

  assert {
    condition     = length(nsxt_policy_security_policy.application.rule) == 5
    error_message = "Expected four allows and a final drop."
  }

  assert {
    condition     = nsxt_policy_security_policy.application.rule[4].action == "DROP" && alltrue([for rule in nsxt_policy_security_policy.application.rule : rule.logged])
    error_message = "Final rule must drop, and all rules must log."
  }

  assert {
    condition     = toset(nsxt_policy_security_policy.application.rule[0].source_groups) == toset([var.client_cidr])
    error_message = "Web access must be limited to approved client range."
  }
}

run "explicit_uplink" {
  command = plan

  variables {
    approve_lab_plan    = true
    enable_tier0_uplink = true
  }

  assert {
    condition     = nsxt_policy_tier1_gateway.lab.tier0_path == var.tier0_gateway_path && contains(nsxt_policy_tier1_gateway.lab.route_advertisement_types, "TIER1_CONNECTED")
    error_message = "Opt-in must use the approved T0 and connected route type only."
  }
}

run "blocked_without_acknowledgement" {
  command = plan

  expect_failures = [nsxt_policy_tier1_gateway.lab]
}

run "reject_duplicate_networks" {
  command = plan

  variables {
    approve_lab_plan = true
    tier_networks = {
      web = "10.70.10.0/24"
      app = "10.70.10.0/24"
      db  = "10.70.30.0/24"
    }
  }

  expect_failures = [var.tier_networks]
}

run "reject_client_overlap" {
  command = plan

  variables {
    approve_lab_plan = true
    client_cidr      = "10.70.10.0/24"
  }

  expect_failures = [nsxt_policy_tier1_gateway.lab]
}


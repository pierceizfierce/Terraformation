run "segmented_routes" {
  command = plan
  assert {
    condition     = length(output.routes) == 4 && !contains(keys(output.routes), "prod-dev") && !contains(keys(output.routes), "dev-prod")
    error_message = "Prod and dev must not have direct TGW routes."
  }
  assert {
    condition     = output.routes["shared-prod"].destination == "10.10.0.0/16" && output.routes["prod-shared"].destination == "10.30.0.0/16"
    error_message = "Both shared service directions must exist."
  }
  assert {
    condition     = length(output.subnets) == 12 && length(distinct([for s in output.subnets : s.cidr])) == 12
    error_message = "Expected unique attachment/workload subnets across three VPCs."
  }
}

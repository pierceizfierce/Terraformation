run "private_storage_design" {
  command = plan
  assert {
    condition     = output.design.workload == "10.40.1.0/24" && output.design.private_endpoint == "10.40.2.0/24"
    error_message = "Expected distinct subnets."
  }
  assert {
    condition     = !output.design.public_network_access && !output.design.shared_key && output.design.allowed_port == 443
    error_message = "Expected private-only OAuth and HTTPS."
  }
  assert {
    condition     = output.design.dns_zone == "privatelink.blob.core.windows.net" && output.design.mock_endpoint_ip == "10.40.2.10"
    error_message = "Unexpected DNS/illustrative IP."
  }
}

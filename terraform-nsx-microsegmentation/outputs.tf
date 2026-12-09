output "mock_ip_plan" {
  description = "Illustrative static VM and gateway IPs; not provisioned guests."
  value = {
    for tier, cidr in var.tier_networks : tier => {
      network = cidr
      gateway = cidrhost(cidr, 1)
      vm_ip   = local.workload_ips[tier]
    }
  }
}

output "segment_paths" {
  value       = { for tier, segment in nsxt_policy_segment.tier : tier => segment.path }
  description = "NSX Policy paths of the lab segments."
}

output "dfw_policy_path" {
  value       = nsxt_policy_security_policy.application.path
  description = "Policy API path for the application firewall section."
}

output "tier0_uplink_enabled" {
  value       = var.enable_tier0_uplink
  description = "False by default to avoid north-south routing changes."
}

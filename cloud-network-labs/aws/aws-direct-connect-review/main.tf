# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    available_connections = number
    bgp_established       = bool
    peak_utilization_pct  = number
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    available_connections = try((var.evidence.available_connections != null && var.evidence.available_connections >= 0 && var.evidence.available_connections >= 2), false)
    bgp_established       = try((var.evidence.bgp_established != null && var.evidence.bgp_established == true), false)
    peak_utilization_pct  = try((var.evidence.peak_utilization_pct != null && var.evidence.peak_utilization_pct >= 0 && var.evidence.peak_utilization_pct <= 75), false)
  }
  healthy = alltrue(values(local.checks))
}

output "acceptance" {
  description = "Per-criterion validation results; no live reachability implied."
  value       = local.checks
  precondition {
    condition     = local.healthy
    error_message = "Evidence failed one or more acceptance criteria."
  }
}

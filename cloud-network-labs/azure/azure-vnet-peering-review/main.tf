# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    connected_peerings       = number
    overlapping_networks     = number
    gateway_transit_reviewed = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    connected_peerings       = try((var.evidence.connected_peerings != null && var.evidence.connected_peerings >= 0 && var.evidence.connected_peerings >= 2), false)
    overlapping_networks     = try((var.evidence.overlapping_networks != null && var.evidence.overlapping_networks >= 0 && var.evidence.overlapping_networks == 0), false)
    gateway_transit_reviewed = try((var.evidence.gateway_transit_reviewed != null && var.evidence.gateway_transit_reviewed == true), false)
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

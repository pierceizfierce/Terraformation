# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    active_uplinks           = number
    lacp_consistent          = bool
    unexpected_blocked_ports = number
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    active_uplinks           = try((var.evidence.active_uplinks != null && var.evidence.active_uplinks >= 0 && var.evidence.active_uplinks >= 2), false)
    lacp_consistent          = try((var.evidence.lacp_consistent != null && var.evidence.lacp_consistent == true), false)
    unexpected_blocked_ports = try((var.evidence.unexpected_blocked_ports != null && var.evidence.unexpected_blocked_ports >= 0 && var.evidence.unexpected_blocked_ports == 0), false)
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

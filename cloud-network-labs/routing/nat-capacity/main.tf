# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    port_utilization_pct = number
    allocation_failures  = number
    logging_enabled      = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    port_utilization_pct = try((var.evidence.port_utilization_pct != null && var.evidence.port_utilization_pct >= 0 && var.evidence.port_utilization_pct <= 70), false)
    allocation_failures  = try((var.evidence.allocation_failures != null && var.evidence.allocation_failures >= 0 && var.evidence.allocation_failures == 0), false)
    logging_enabled      = try((var.evidence.logging_enabled != null && var.evidence.logging_enabled == true), false)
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

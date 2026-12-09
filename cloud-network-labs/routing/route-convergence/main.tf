# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    convergence_seconds = number
    lost_prefixes       = number
    stable_neighbors    = number
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    convergence_seconds = try((var.evidence.convergence_seconds != null && var.evidence.convergence_seconds >= 0 && var.evidence.convergence_seconds <= 30), false)
    lost_prefixes       = try((var.evidence.lost_prefixes != null && var.evidence.lost_prefixes >= 0 && var.evidence.lost_prefixes == 0), false)
    stable_neighbors    = try((var.evidence.stable_neighbors != null && var.evidence.stable_neighbors >= 0 && var.evidence.stable_neighbors >= 2), false)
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

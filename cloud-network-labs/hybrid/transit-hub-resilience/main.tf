# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    independent_paths        = number
    single_points_of_failure = number
    failover_verified        = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    independent_paths        = try((var.evidence.independent_paths != null && var.evidence.independent_paths >= 0 && var.evidence.independent_paths >= 2), false)
    single_points_of_failure = try((var.evidence.single_points_of_failure != null && var.evidence.single_points_of_failure >= 0 && var.evidence.single_points_of_failure == 0), false)
    failover_verified        = try((var.evidence.failover_verified != null && var.evidence.failover_verified == true), false)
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

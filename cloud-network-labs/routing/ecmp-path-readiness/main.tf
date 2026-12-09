# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    active_paths      = number
    unhealthy_paths   = number
    metric_consistent = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    active_paths      = try((var.evidence.active_paths != null && var.evidence.active_paths >= 0 && var.evidence.active_paths >= 2), false)
    unhealthy_paths   = try((var.evidence.unhealthy_paths != null && var.evidence.unhealthy_paths >= 0 && var.evidence.unhealthy_paths == 0), false)
    metric_consistent = try((var.evidence.metric_consistent != null && var.evidence.metric_consistent == true), false)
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

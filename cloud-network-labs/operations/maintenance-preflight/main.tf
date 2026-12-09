# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    approval_present   = bool
    monitoring_healthy = bool
    rollback_ready     = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    approval_present   = try((var.evidence.approval_present != null && var.evidence.approval_present == true), false)
    monitoring_healthy = try((var.evidence.monitoring_healthy != null && var.evidence.monitoring_healthy == true), false)
    rollback_ready     = try((var.evidence.rollback_ready != null && var.evidence.rollback_ready == true), false)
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

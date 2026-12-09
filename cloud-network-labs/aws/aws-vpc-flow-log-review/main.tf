# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    unlogged_vpcs     = number
    delivery_failures = number
    retention_days    = number
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    unlogged_vpcs     = try((var.evidence.unlogged_vpcs != null && var.evidence.unlogged_vpcs >= 0 && var.evidence.unlogged_vpcs == 0), false)
    delivery_failures = try((var.evidence.delivery_failures != null && var.evidence.delivery_failures >= 0 && var.evidence.delivery_failures == 0), false)
    retention_days    = try((var.evidence.retention_days != null && var.evidence.retention_days >= 0 && var.evidence.retention_days >= 30), false)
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

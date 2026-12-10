# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    pool_used_pct = number
    decline_count = number
    relay_healthy = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    pool_used_pct = try((var.evidence.pool_used_pct != null && var.evidence.pool_used_pct >= 0 && var.evidence.pool_used_pct <= 80), false)
    decline_count = try((var.evidence.decline_count != null && var.evidence.decline_count >= 0 && var.evidence.decline_count == 0), false)
    relay_healthy = try((var.evidence.relay_healthy != null && var.evidence.relay_healthy == true), false)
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

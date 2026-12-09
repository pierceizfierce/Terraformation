# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    offset_ms         = number
    synchronized      = bool
    reachable_sources = number
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    offset_ms         = try((var.evidence.offset_ms != null && var.evidence.offset_ms >= 0 && var.evidence.offset_ms <= 100), false)
    synchronized      = try((var.evidence.synchronized != null && var.evidence.synchronized == true), false)
    reachable_sources = try((var.evidence.reachable_sources != null && var.evidence.reachable_sources >= 0 && var.evidence.reachable_sources >= 2), false)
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

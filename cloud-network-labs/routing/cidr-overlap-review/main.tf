# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    overlap_count          = number
    invalid_cidrs          = number
    documented_allocations = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    overlap_count          = try((var.evidence.overlap_count != null && var.evidence.overlap_count >= 0 && var.evidence.overlap_count == 0), false)
    invalid_cidrs          = try((var.evidence.invalid_cidrs != null && var.evidence.invalid_cidrs >= 0 && var.evidence.invalid_cidrs == 0), false)
    documented_allocations = try((var.evidence.documented_allocations != null && var.evidence.documented_allocations == true), false)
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

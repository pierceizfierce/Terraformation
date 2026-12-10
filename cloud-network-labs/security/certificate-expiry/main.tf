# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    days_remaining = number
    chain_valid    = bool
    hostname_match = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    days_remaining = try((var.evidence.days_remaining != null && var.evidence.days_remaining >= 0 && var.evidence.days_remaining >= 30), false)
    chain_valid    = try((var.evidence.chain_valid != null && var.evidence.chain_valid == true), false)
    hostname_match = try((var.evidence.hostname_match != null && var.evidence.hostname_match == true), false)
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

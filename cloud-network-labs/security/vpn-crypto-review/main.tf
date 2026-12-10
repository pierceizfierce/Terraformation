# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    approved_cipher    = bool
    approved_integrity = bool
    rekey_failures     = number
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    approved_cipher    = try((var.evidence.approved_cipher != null && var.evidence.approved_cipher == true), false)
    approved_integrity = try((var.evidence.approved_integrity != null && var.evidence.approved_integrity == true), false)
    rekey_failures     = try((var.evidence.rekey_failures != null && var.evidence.rekey_failures >= 0 && var.evidence.rekey_failures == 0), false)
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

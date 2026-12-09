# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    unintended_shadowed_rules = number
    unowned_rules             = number
    logging_enabled           = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    unintended_shadowed_rules = try((var.evidence.unintended_shadowed_rules != null && var.evidence.unintended_shadowed_rules >= 0 && var.evidence.unintended_shadowed_rules == 0), false)
    unowned_rules             = try((var.evidence.unowned_rules != null && var.evidence.unowned_rules >= 0 && var.evidence.unowned_rules == 0), false)
    logging_enabled           = try((var.evidence.logging_enabled != null && var.evidence.logging_enabled == true), false)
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

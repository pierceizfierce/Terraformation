# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    approved            = bool
    overbroad_rules     = number
    rollback_documented = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    approved            = try((var.evidence.approved != null && var.evidence.approved == true), false)
    overbroad_rules     = try((var.evidence.overbroad_rules != null && var.evidence.overbroad_rules >= 0 && var.evidence.overbroad_rules == 0), false)
    rollback_documented = try((var.evidence.rollback_documented != null && var.evidence.rollback_documented == true), false)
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

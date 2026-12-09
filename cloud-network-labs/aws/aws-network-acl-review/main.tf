# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    missing_return_rules   = number
    unexpected_allow_count = number
    rule_order_verified    = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    missing_return_rules   = try((var.evidence.missing_return_rules != null && var.evidence.missing_return_rules >= 0 && var.evidence.missing_return_rules == 0), false)
    unexpected_allow_count = try((var.evidence.unexpected_allow_count != null && var.evidence.unexpected_allow_count >= 0 && var.evidence.unexpected_allow_count == 0), false)
    rule_order_verified    = try((var.evidence.rule_order_verified != null && var.evidence.rule_order_verified == true), false)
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

# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    wrong_answers         = number
    failed_queries        = number
    private_zone_verified = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    wrong_answers         = try((var.evidence.wrong_answers != null && var.evidence.wrong_answers >= 0 && var.evidence.wrong_answers == 0), false)
    failed_queries        = try((var.evidence.failed_queries != null && var.evidence.failed_queries >= 0 && var.evidence.failed_queries == 0), false)
    private_zone_verified = try((var.evidence.private_zone_verified != null && var.evidence.private_zone_verified == true), false)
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

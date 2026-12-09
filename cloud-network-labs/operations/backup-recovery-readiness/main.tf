# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    backup_age_hours    = number
    restore_test_passed = bool
    encrypted_backup    = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    backup_age_hours    = try((var.evidence.backup_age_hours != null && var.evidence.backup_age_hours >= 0 && var.evidence.backup_age_hours <= 24), false)
    restore_test_passed = try((var.evidence.restore_test_passed != null && var.evidence.restore_test_passed == true), false)
    encrypted_backup    = try((var.evidence.encrypted_backup != null && var.evidence.encrypted_backup == true), false)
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

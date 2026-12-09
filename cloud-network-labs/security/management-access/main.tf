# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    public_admin_rules = number
    ssh_enabled        = bool
    legacy_protocols   = number
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    public_admin_rules = try((var.evidence.public_admin_rules != null && var.evidence.public_admin_rules >= 0 && var.evidence.public_admin_rules == 0), false)
    ssh_enabled        = try((var.evidence.ssh_enabled != null && var.evidence.ssh_enabled == true), false)
    legacy_protocols   = try((var.evidence.legacy_protocols != null && var.evidence.legacy_protocols >= 0 && var.evidence.legacy_protocols == 0), false)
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

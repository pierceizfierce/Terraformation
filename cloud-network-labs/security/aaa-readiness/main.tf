# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    central_auth_healthy  = bool
    break_glass_tested    = bool
    shared_admin_accounts = number
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    central_auth_healthy  = try((var.evidence.central_auth_healthy != null && var.evidence.central_auth_healthy == true), false)
    break_glass_tested    = try((var.evidence.break_glass_tested != null && var.evidence.break_glass_tested == true), false)
    shared_admin_accounts = try((var.evidence.shared_admin_accounts != null && var.evidence.shared_admin_accounts >= 0 && var.evidence.shared_admin_accounts == 0), false)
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

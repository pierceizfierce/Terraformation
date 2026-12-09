# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    unauthorized_paths  = number
    default_deny        = bool
    exceptions_reviewed = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    unauthorized_paths  = try((var.evidence.unauthorized_paths != null && var.evidence.unauthorized_paths >= 0 && var.evidence.unauthorized_paths == 0), false)
    default_deny        = try((var.evidence.default_deny != null && var.evidence.default_deny == true), false)
    exceptions_reviewed = try((var.evidence.exceptions_reviewed != null && var.evidence.exceptions_reviewed == true), false)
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

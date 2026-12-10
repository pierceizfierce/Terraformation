# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    bypass_routes    = number
    asymmetric_paths = number
    logging_enabled  = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    bypass_routes    = try((var.evidence.bypass_routes != null && var.evidence.bypass_routes >= 0 && var.evidence.bypass_routes == 0), false)
    asymmetric_paths = try((var.evidence.asymmetric_paths != null && var.evidence.asymmetric_paths >= 0 && var.evidence.asymmetric_paths == 0), false)
    logging_enabled  = try((var.evidence.logging_enabled != null && var.evidence.logging_enabled == true), false)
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

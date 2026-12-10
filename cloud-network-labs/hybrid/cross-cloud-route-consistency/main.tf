# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    missing_routes        = number
    conflicting_routes    = number
    approved_transit_only = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    missing_routes        = try((var.evidence.missing_routes != null && var.evidence.missing_routes >= 0 && var.evidence.missing_routes == 0), false)
    conflicting_routes    = try((var.evidence.conflicting_routes != null && var.evidence.conflicting_routes >= 0 && var.evidence.conflicting_routes == 0), false)
    approved_transit_only = try((var.evidence.approved_transit_only != null && var.evidence.approved_transit_only == true), false)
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

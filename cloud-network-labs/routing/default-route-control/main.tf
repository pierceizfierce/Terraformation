# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    default_routes     = number
    approved_next_hop  = bool
    blackhole_defaults = number
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    default_routes     = try((var.evidence.default_routes != null && var.evidence.default_routes >= 0 && var.evidence.default_routes == 1), false)
    approved_next_hop  = try((var.evidence.approved_next_hop != null && var.evidence.approved_next_hop == true), false)
    blackhole_defaults = try((var.evidence.blackhole_defaults != null && var.evidence.blackhole_defaults >= 0 && var.evidence.blackhole_defaults == 0), false)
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

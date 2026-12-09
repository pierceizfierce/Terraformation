# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    wrong_next_hops     = number
    blackhole_routes    = number
    inspection_required = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    wrong_next_hops     = try((var.evidence.wrong_next_hops != null && var.evidence.wrong_next_hops >= 0 && var.evidence.wrong_next_hops == 0), false)
    blackhole_routes    = try((var.evidence.blackhole_routes != null && var.evidence.blackhole_routes >= 0 && var.evidence.blackhole_routes == 0), false)
    inspection_required = try((var.evidence.inspection_required != null && var.evidence.inspection_required == true), false)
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

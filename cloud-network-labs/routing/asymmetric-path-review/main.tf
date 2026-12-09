# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    forward_return_match  = bool
    untracked_sessions    = number
    reverse_route_present = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    forward_return_match  = try((var.evidence.forward_return_match != null && var.evidence.forward_return_match == true), false)
    untracked_sessions    = try((var.evidence.untracked_sessions != null && var.evidence.untracked_sessions >= 0 && var.evidence.untracked_sessions == 0), false)
    reverse_route_present = try((var.evidence.reverse_route_present != null && var.evidence.reverse_route_present == true), false)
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

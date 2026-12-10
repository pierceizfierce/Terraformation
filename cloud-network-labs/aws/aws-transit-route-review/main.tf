# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    unexpected_propagations    = number
    blackhole_routes           = number
    isolated_environment_paths = number
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    unexpected_propagations    = try((var.evidence.unexpected_propagations != null && var.evidence.unexpected_propagations >= 0 && var.evidence.unexpected_propagations == 0), false)
    blackhole_routes           = try((var.evidence.blackhole_routes != null && var.evidence.blackhole_routes >= 0 && var.evidence.blackhole_routes == 0), false)
    isolated_environment_paths = try((var.evidence.isolated_environment_paths != null && var.evidence.isolated_environment_paths >= 0 && var.evidence.isolated_environment_paths == 0), false)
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

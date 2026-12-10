# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    unexpected_asns            = number
    unexpected_external_routes = number
    export_filter_enabled      = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    unexpected_asns            = try((var.evidence.unexpected_asns != null && var.evidence.unexpected_asns >= 0 && var.evidence.unexpected_asns == 0), false)
    unexpected_external_routes = try((var.evidence.unexpected_external_routes != null && var.evidence.unexpected_external_routes >= 0 && var.evidence.unexpected_external_routes == 0), false)
    export_filter_enabled      = try((var.evidence.export_filter_enabled != null && var.evidence.export_filter_enabled == true), false)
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

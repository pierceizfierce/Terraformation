# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    advertised_prefixes  = number
    prefix_limit_enabled = bool
    unexpected_prefixes  = number
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    advertised_prefixes  = try((var.evidence.advertised_prefixes != null && var.evidence.advertised_prefixes >= 0 && var.evidence.advertised_prefixes <= 100), false)
    prefix_limit_enabled = try((var.evidence.prefix_limit_enabled != null && var.evidence.prefix_limit_enabled == true), false)
    unexpected_prefixes  = try((var.evidence.unexpected_prefixes != null && var.evidence.unexpected_prefixes >= 0 && var.evidence.unexpected_prefixes == 0), false)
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

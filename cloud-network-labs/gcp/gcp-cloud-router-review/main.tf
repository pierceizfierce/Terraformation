# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    established_peers   = number
    missing_prefixes    = number
    unexpected_prefixes = number
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    established_peers   = try((var.evidence.established_peers != null && var.evidence.established_peers >= 0 && var.evidence.established_peers >= 2), false)
    missing_prefixes    = try((var.evidence.missing_prefixes != null && var.evidence.missing_prefixes >= 0 && var.evidence.missing_prefixes == 0), false)
    unexpected_prefixes = try((var.evidence.unexpected_prefixes != null && var.evidence.unexpected_prefixes >= 0 && var.evidence.unexpected_prefixes == 0), false)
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

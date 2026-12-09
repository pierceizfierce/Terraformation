# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    established_peers = number
    flaps             = number
    accepted_prefixes = number
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    established_peers = try((var.evidence.established_peers != null && var.evidence.established_peers >= 0 && var.evidence.established_peers >= 2), false)
    flaps             = try((var.evidence.flaps != null && var.evidence.flaps >= 0 && var.evidence.flaps <= 0), false)
    accepted_prefixes = try((var.evidence.accepted_prefixes != null && var.evidence.accepted_prefixes >= 0 && var.evidence.accepted_prefixes >= 1), false)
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

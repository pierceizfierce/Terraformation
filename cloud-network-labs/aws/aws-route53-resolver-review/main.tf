# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    resolver_addresses = number
    failed_queries     = number
    forwarding_loop    = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    resolver_addresses = try((var.evidence.resolver_addresses != null && var.evidence.resolver_addresses >= 0 && var.evidence.resolver_addresses >= 2), false)
    failed_queries     = try((var.evidence.failed_queries != null && var.evidence.failed_queries >= 0 && var.evidence.failed_queries == 0), false)
    forwarding_loop    = try((var.evidence.forwarding_loop != null && var.evidence.forwarding_loop == false), false)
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

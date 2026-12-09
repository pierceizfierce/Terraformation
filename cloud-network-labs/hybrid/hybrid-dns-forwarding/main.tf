# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    forwarder_reachable = bool
    wrong_view_answers  = number
    resolver_loops      = number
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    forwarder_reachable = try((var.evidence.forwarder_reachable != null && var.evidence.forwarder_reachable == true), false)
    wrong_view_answers  = try((var.evidence.wrong_view_answers != null && var.evidence.wrong_view_answers >= 0 && var.evidence.wrong_view_answers == 0), false)
    resolver_loops      = try((var.evidence.resolver_loops != null && var.evidence.resolver_loops >= 0 && var.evidence.resolver_loops == 0), false)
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

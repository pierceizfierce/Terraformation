# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    public_fallback     = bool
    policy_reviewed     = bool
    private_dns_enabled = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    public_fallback     = try((var.evidence.public_fallback != null && var.evidence.public_fallback == false), false)
    policy_reviewed     = try((var.evidence.policy_reviewed != null && var.evidence.policy_reviewed == true), false)
    private_dns_enabled = try((var.evidence.private_dns_enabled != null && var.evidence.private_dns_enabled == true), false)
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

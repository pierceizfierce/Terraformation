# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    healthy_backends    = number
    probe_failures      = number
    probe_path_approved = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    healthy_backends    = try((var.evidence.healthy_backends != null && var.evidence.healthy_backends >= 0 && var.evidence.healthy_backends >= 2), false)
    probe_failures      = try((var.evidence.probe_failures != null && var.evidence.probe_failures >= 0 && var.evidence.probe_failures == 0), false)
    probe_path_approved = try((var.evidence.probe_path_approved != null && var.evidence.probe_path_approved == true), false)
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

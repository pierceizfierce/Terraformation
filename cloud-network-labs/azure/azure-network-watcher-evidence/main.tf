# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    failed_required_paths = number
    unexpected_paths      = number
    evidence_complete     = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    failed_required_paths = try((var.evidence.failed_required_paths != null && var.evidence.failed_required_paths >= 0 && var.evidence.failed_required_paths == 0), false)
    unexpected_paths      = try((var.evidence.unexpected_paths != null && var.evidence.unexpected_paths >= 0 && var.evidence.unexpected_paths == 0), false)
    evidence_complete     = try((var.evidence.evidence_complete != null && var.evidence.evidence_complete == true), false)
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

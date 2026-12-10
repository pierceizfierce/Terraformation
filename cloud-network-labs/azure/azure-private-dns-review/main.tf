# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    unlinked_vnets     = number
    wrong_answers      = number
    private_resolution = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    unlinked_vnets     = try((var.evidence.unlinked_vnets != null && var.evidence.unlinked_vnets >= 0 && var.evidence.unlinked_vnets == 0), false)
    wrong_answers      = try((var.evidence.wrong_answers != null && var.evidence.wrong_answers >= 0 && var.evidence.wrong_answers == 0), false)
    private_resolution = try((var.evidence.private_resolution != null && var.evidence.private_resolution == true), false)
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

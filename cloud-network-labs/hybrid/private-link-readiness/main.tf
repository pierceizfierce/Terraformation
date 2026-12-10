# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    private_resolution = bool
    public_fallback    = bool
    approved_endpoint  = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    private_resolution = try((var.evidence.private_resolution != null && var.evidence.private_resolution == true), false)
    public_fallback    = try((var.evidence.public_fallback != null && var.evidence.public_fallback == false), false)
    approved_endpoint  = try((var.evidence.approved_endpoint != null && var.evidence.approved_endpoint == true), false)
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

# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    delivery_lag_seconds = number
    dropped_events       = number
    encrypted_transport  = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    delivery_lag_seconds = try((var.evidence.delivery_lag_seconds != null && var.evidence.delivery_lag_seconds >= 0 && var.evidence.delivery_lag_seconds <= 120), false)
    dropped_events       = try((var.evidence.dropped_events != null && var.evidence.dropped_events >= 0 && var.evidence.dropped_events == 0), false)
    encrypted_transport  = try((var.evidence.encrypted_transport != null && var.evidence.encrypted_transport == true), false)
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

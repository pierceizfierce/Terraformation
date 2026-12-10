# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    peak_utilization_pct = number
    errored_seconds      = number
    redundant_circuit    = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    peak_utilization_pct = try((var.evidence.peak_utilization_pct != null && var.evidence.peak_utilization_pct >= 0 && var.evidence.peak_utilization_pct <= 75), false)
    errored_seconds      = try((var.evidence.errored_seconds != null && var.evidence.errored_seconds >= 0 && var.evidence.errored_seconds == 0), false)
    redundant_circuit    = try((var.evidence.redundant_circuit != null && var.evidence.redundant_circuit == true), false)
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

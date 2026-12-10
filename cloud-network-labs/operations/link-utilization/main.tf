# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    peak_utilization_pct = number
    queue_drops          = number
    link_up              = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    peak_utilization_pct = try((var.evidence.peak_utilization_pct != null && var.evidence.peak_utilization_pct >= 0 && var.evidence.peak_utilization_pct <= 80), false)
    queue_drops          = try((var.evidence.queue_drops != null && var.evidence.queue_drops >= 0 && var.evidence.queue_drops == 0), false)
    link_up              = try((var.evidence.link_up != null && var.evidence.link_up == true), false)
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

# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    loss_pct  = number
    jitter_ms = number
    rtt_ms    = number
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    loss_pct  = try((var.evidence.loss_pct != null && var.evidence.loss_pct >= 0 && var.evidence.loss_pct <= 1), false)
    jitter_ms = try((var.evidence.jitter_ms != null && var.evidence.jitter_ms >= 0 && var.evidence.jitter_ms <= 20), false)
    rtt_ms    = try((var.evidence.rtt_ms != null && var.evidence.rtt_ms >= 0 && var.evidence.rtt_ms <= 150), false)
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

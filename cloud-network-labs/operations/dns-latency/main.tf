# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    p95_latency_ms         = number
    timeout_count          = number
    expected_answers_match = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    p95_latency_ms         = try((var.evidence.p95_latency_ms != null && var.evidence.p95_latency_ms >= 0 && var.evidence.p95_latency_ms <= 100), false)
    timeout_count          = try((var.evidence.timeout_count != null && var.evidence.timeout_count >= 0 && var.evidence.timeout_count == 0), false)
    expected_answers_match = try((var.evidence.expected_answers_match != null && var.evidence.expected_answers_match == true), false)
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

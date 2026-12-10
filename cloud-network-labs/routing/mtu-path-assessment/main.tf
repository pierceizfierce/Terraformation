# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    path_mtu_bytes          = number
    fragmentation_drops     = number
    icmp_feedback_available = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    path_mtu_bytes          = try((var.evidence.path_mtu_bytes != null && var.evidence.path_mtu_bytes >= 0 && var.evidence.path_mtu_bytes >= 1400), false)
    fragmentation_drops     = try((var.evidence.fragmentation_drops != null && var.evidence.fragmentation_drops >= 0 && var.evidence.fragmentation_drops == 0), false)
    icmp_feedback_available = try((var.evidence.icmp_feedback_available != null && var.evidence.icmp_feedback_available == true), false)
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

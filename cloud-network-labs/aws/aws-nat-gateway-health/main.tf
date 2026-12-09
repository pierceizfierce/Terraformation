# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    error_port_allocations = number
    packet_drop_count      = number
    available_gateways     = number
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    error_port_allocations = try((var.evidence.error_port_allocations != null && var.evidence.error_port_allocations >= 0 && var.evidence.error_port_allocations == 0), false)
    packet_drop_count      = try((var.evidence.packet_drop_count != null && var.evidence.packet_drop_count >= 0 && var.evidence.packet_drop_count == 0), false)
    available_gateways     = try((var.evidence.available_gateways != null && var.evidence.available_gateways >= 0 && var.evidence.available_gateways >= 2), false)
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

# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    active_tunnels          = number
    packet_loss_pct         = number
    route_failover_verified = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    active_tunnels          = try((var.evidence.active_tunnels != null && var.evidence.active_tunnels >= 0 && var.evidence.active_tunnels >= 2), false)
    packet_loss_pct         = try((var.evidence.packet_loss_pct != null && var.evidence.packet_loss_pct >= 0 && var.evidence.packet_loss_pct <= 1), false)
    route_failover_verified = try((var.evidence.route_failover_verified != null && var.evidence.route_failover_verified == true), false)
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

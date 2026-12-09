# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    daily_gib               = number
    unexpected_public_flows = number
    flow_inventory_complete = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    daily_gib               = try((var.evidence.daily_gib != null && var.evidence.daily_gib >= 0 && var.evidence.daily_gib <= 100), false)
    unexpected_public_flows = try((var.evidence.unexpected_public_flows != null && var.evidence.unexpected_public_flows >= 0 && var.evidence.unexpected_public_flows == 0), false)
    flow_inventory_complete = try((var.evidence.flow_inventory_complete != null && var.evidence.flow_inventory_complete == true), false)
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

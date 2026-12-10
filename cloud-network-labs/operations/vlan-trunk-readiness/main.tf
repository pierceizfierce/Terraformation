# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    missing_vlans     = number
    native_vlan_match = bool
    unexpected_vlans  = number
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    missing_vlans     = try((var.evidence.missing_vlans != null && var.evidence.missing_vlans >= 0 && var.evidence.missing_vlans == 0), false)
    native_vlan_match = try((var.evidence.native_vlan_match != null && var.evidence.native_vlan_match == true), false)
    unexpected_vlans  = try((var.evidence.unexpected_vlans != null && var.evidence.unexpected_vlans >= 0 && var.evidence.unexpected_vlans == 0), false)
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

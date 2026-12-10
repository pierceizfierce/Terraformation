# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    crc_delta     = number
    discard_delta = number
    link_flaps    = number
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    crc_delta     = try((var.evidence.crc_delta != null && var.evidence.crc_delta >= 0 && var.evidence.crc_delta == 0), false)
    discard_delta = try((var.evidence.discard_delta != null && var.evidence.discard_delta >= 0 && var.evidence.discard_delta <= 10), false)
    link_flaps    = try((var.evidence.link_flaps != null && var.evidence.link_flaps >= 0 && var.evidence.link_flaps == 0), false)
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

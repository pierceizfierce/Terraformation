# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    unapproved_destinations = number
    egress_logging          = bool
    unrestricted_rules      = number
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    unapproved_destinations = try((var.evidence.unapproved_destinations != null && var.evidence.unapproved_destinations >= 0 && var.evidence.unapproved_destinations == 0), false)
    egress_logging          = try((var.evidence.egress_logging != null && var.evidence.egress_logging == true), false)
    unrestricted_rules      = try((var.evidence.unrestricted_rules != null && var.evidence.unrestricted_rules >= 0 && var.evidence.unrestricted_rules == 0), false)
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

# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    healthy_targets     = number
    unhealthy_targets   = number
    cross_zone_reviewed = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    healthy_targets     = try((var.evidence.healthy_targets != null && var.evidence.healthy_targets >= 0 && var.evidence.healthy_targets >= 2), false)
    unhealthy_targets   = try((var.evidence.unhealthy_targets != null && var.evidence.unhealthy_targets >= 0 && var.evidence.unhealthy_targets == 0), false)
    cross_zone_reviewed = try((var.evidence.cross_zone_reviewed != null && var.evidence.cross_zone_reviewed == true), false)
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

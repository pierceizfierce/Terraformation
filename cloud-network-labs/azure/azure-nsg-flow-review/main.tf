# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    public_admin_rules       = number
    unapproved_ingress_rules = number
    review_complete          = bool
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    public_admin_rules       = try((var.evidence.public_admin_rules != null && var.evidence.public_admin_rules >= 0 && var.evidence.public_admin_rules == 0), false)
    unapproved_ingress_rules = try((var.evidence.unapproved_ingress_rules != null && var.evidence.unapproved_ingress_rules >= 0 && var.evidence.unapproved_ingress_rules == 0), false)
    review_complete          = try((var.evidence.review_complete != null && var.evidence.review_complete == true), false)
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

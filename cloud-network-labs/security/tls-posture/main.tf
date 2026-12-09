# Provider-free intent validation; no infrastructure is created.
terraform {
  required_version = ">= 1.6.0"
}

variable "evidence" {
  description = "Synthetic normalized evidence for the acceptance gate."
  type = object({
    legacy_tls_enabled = bool
    certificate_valid  = bool
    weak_cipher_count  = number
  })
  nullable = false
}

locals {
  # Null or absent observations cannot satisfy the acceptance gate.
  checks = {
    legacy_tls_enabled = try((var.evidence.legacy_tls_enabled != null && var.evidence.legacy_tls_enabled == false), false)
    certificate_valid  = try((var.evidence.certificate_valid != null && var.evidence.certificate_valid == true), false)
    weak_cipher_count  = try((var.evidence.weak_cipher_count != null && var.evidence.weak_cipher_count >= 0 && var.evidence.weak_cipher_count == 0), false)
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

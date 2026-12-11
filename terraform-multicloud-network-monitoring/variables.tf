variable "expected_paths" {
  description = "Fictional path inventory shared with hybrid-network-health-monitor."
  type        = set(string)
  default     = ["azure-gcp-primary", "azure-gcp-secondary", "azure-branch"]
  validation {
    condition     = length(var.expected_paths) > 0 && alltrue([for p in var.expected_paths : can(regex("^[a-z0-9-]{1,64}$", p))])
    error_message = "Path names must be non-empty lowercase identifiers."
  }
}
variable "latency_warn_ms" {
  type    = number
  default = 100
  validation {
    condition     = var.latency_warn_ms > 0
    error_message = "Latency threshold must be positive."
  }
}
variable "loss_warn_percent" {
  type    = number
  default = 2
  validation {
    condition     = var.loss_warn_percent > 0 && var.loss_warn_percent <= 100
    error_message = "Loss threshold must be between zero and 100."
  }
}
variable "stale_seconds" {
  type    = number
  default = 300
  validation {
    condition     = var.stale_seconds >= 60
    error_message = "Allow at least 60 seconds for collector updates."
  }
}
variable "datasource_uid" {
  type    = string
  default = "atlas-lab-prometheus"
}

# Disabled by default to prevent accidental resource creation.
variable "enable_lab" {
  description = "Enable an approved isolated lab plan; not deployment approval."
  type        = bool
  default     = false
}

# Cloud region. Replace mock values only in an approved lab.
variable "region" {
  description = "Cloud region."
  type        = string
  default     = "us-east-1"
}

# Resource name within your approved naming standard. Replace mock values only in an approved lab.
variable "name" {
  description = "Resource name within your approved naming standard."
  type        = string
  default     = "atlas-capture-session"
}

# Source eni. Replace mock values only in an approved lab.
variable "source_eni" {
  description = "Source eni."
  type        = string
  default     = "eni-0123456789abcdef0"
}

# Mirror target id. Replace mock values only in an approved lab.
variable "mirror_target_id" {
  description = "Mirror target id."
  type        = string
  default     = "tmt-0123456789abcdef0"
}

# Mirror filter id. Replace mock values only in an approved lab.
variable "mirror_filter_id" {
  description = "Mirror filter id."
  type        = string
  default     = "tmf-0123456789abcdef0"
}

variable "tags" {
  description = "Non-sensitive ownership and environment labels."
  type        = map(string)
  default     = { Environment = "lab", ManagedBy = "terraform" }
}

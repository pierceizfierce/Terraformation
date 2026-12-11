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
  default     = "atlas-unhealthy-target"
}

# Load balancer dimension. Replace mock values only in an approved lab.
variable "load_balancer_dimension" {
  description = "Load balancer dimension."
  type        = string
  default     = "app/atlas-private-alb/0123456789abcdef"
}

# Target group dimension. Replace mock values only in an approved lab.
variable "target_group_dimension" {
  description = "Target group dimension."
  type        = string
  default     = "targetgroup/atlas-app/0123456789abcdef"
}

# Notification arn. Replace mock values only in an approved lab.
variable "notification_arn" {
  description = "Notification arn."
  type        = string
  default     = "arn:aws:sns:us-east-1:111122223333:atlas-alerts"
}

variable "tags" {
  description = "Non-sensitive ownership and environment labels."
  type        = map(string)
  default     = { Environment = "lab", ManagedBy = "terraform" }
}

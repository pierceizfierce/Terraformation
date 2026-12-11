# Disabled by default to prevent accidental resource creation.
variable "enable_lab" {
  description = "Enable an approved isolated lab plan; not deployment approval."
  type        = bool
  default     = false
}

# Explicit GCP project ID. Replace mock values only in an approved lab.
variable "project_id" {
  description = "Explicit GCP project ID."
  type        = string
  default     = "atlas-demo-project"
}

# Resource name within your approved naming standard. Replace mock values only in an approved lab.
variable "name" {
  description = "Resource name within your approved naming standard."
  type        = string
  default     = "atlas-network-rx-rate"
}

# Instance id. Replace mock values only in an approved lab.
variable "instance_id" {
  description = "Instance id."
  type        = string
  default     = "1111222233334444555"
}

# Notification channel. Replace mock values only in an approved lab.
variable "notification_channel" {
  description = "Notification channel."
  type        = string
  default     = "projects/atlas-demo-project/notificationChannels/1111222233334444"
}

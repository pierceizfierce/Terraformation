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
  default     = "atlas-internal-backend"
}

# Cloud region. Replace mock values only in an approved lab.
variable "region" {
  description = "Cloud region."
  type        = string
  default     = "us-central1"
}

# Health check. Replace mock values only in an approved lab.
variable "health_check" {
  description = "Health check."
  type        = string
  default     = "projects/atlas-demo-project/regions/us-central1/healthChecks/atlas-https"
}

# Instance group. Replace mock values only in an approved lab.
variable "instance_group" {
  description = "Instance group."
  type        = string
  default     = "projects/atlas-demo-project/zones/us-central1-a/instanceGroups/atlas-apps"
}

# Port name. Replace mock values only in an approved lab.
variable "port_name" {
  description = "Port name."
  type        = string
  default     = "https"
}

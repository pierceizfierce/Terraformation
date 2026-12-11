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
  default     = "atlas-private-zone"
}

# Dns name. Replace mock values only in an approved lab.
variable "dns_name" {
  description = "Dns name."
  type        = string
  default     = "lab.example."
}

# Existing GCP VPC name or self-link. Replace mock values only in an approved lab.
variable "network" {
  description = "Existing GCP VPC name or self-link."
  type        = string
  default     = "projects/atlas-demo-project/global/networks/atlas-hub"
}

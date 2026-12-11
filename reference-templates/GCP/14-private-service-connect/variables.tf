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
  default     = "atlas-psc"
}

# Cloud region. Replace mock values only in an approved lab.
variable "region" {
  description = "Cloud region."
  type        = string
  default     = "us-central1"
}

# Existing GCP VPC name or self-link. Replace mock values only in an approved lab.
variable "network" {
  description = "Existing GCP VPC name or self-link."
  type        = string
  default     = "projects/atlas-demo-project/global/networks/atlas-hub"
}

# Subnetwork. Replace mock values only in an approved lab.
variable "subnetwork" {
  description = "Subnetwork."
  type        = string
  default     = "projects/atlas-demo-project/regions/us-central1/subnetworks/atlas-private"
}

# Address. Replace mock values only in an approved lab.
variable "address" {
  description = "Address."
  type        = string
  default     = "projects/atlas-demo-project/regions/us-central1/addresses/atlas-psc-ip"
}

# Service attachment. Replace mock values only in an approved lab.
variable "service_attachment" {
  description = "Service attachment."
  type        = string
  default     = "projects/atlas-producer-demo/regions/us-central1/serviceAttachments/atlas-api"
}

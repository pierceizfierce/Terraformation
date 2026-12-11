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
  default     = "atlas-private-vm"
}

# Zone. Replace mock values only in an approved lab.
variable "zone" {
  description = "Zone."
  type        = string
  default     = "us-central1-a"
}

# Machine type. Replace mock values only in an approved lab.
variable "machine_type" {
  description = "Machine type."
  type        = string
  default     = "e2-medium"
}

# Subnetwork. Replace mock values only in an approved lab.
variable "subnetwork" {
  description = "Subnetwork."
  type        = string
  default     = "projects/atlas-demo-project/regions/us-central1/subnetworks/atlas-private"
}

# Service account. Replace mock values only in an approved lab.
variable "service_account" {
  description = "Service account."
  type        = string
  default     = "atlas-vm@atlas-demo-project.iam.gserviceaccount.com"
}

# Image. Replace mock values only in an approved lab.
variable "image" {
  description = "Image."
  type        = string
  default     = "debian-cloud/debian-12"
}

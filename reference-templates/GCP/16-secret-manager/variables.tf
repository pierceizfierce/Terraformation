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
  default     = "atlas-app-secret"
}

# Azure location. Replace mock values only in an approved lab.
variable "location" {
  description = "Azure location."
  type        = string
  default     = "us-central1"
}

# Kms key name. Replace mock values only in an approved lab.
variable "kms_key_name" {
  description = "Kms key name."
  type        = string
  default     = "projects/atlas-demo-project/locations/us-central1/keyRings/atlas-secrets/cryptoKeys/atlas-secret"
}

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
  default     = "atlas-hybrid-router"
}

# Existing GCP VPC name or self-link. Replace mock values only in an approved lab.
variable "network" {
  description = "Existing GCP VPC name or self-link."
  type        = string
  default     = "projects/atlas-demo-project/global/networks/atlas-hub"
}

# Cloud region. Replace mock values only in an approved lab.
variable "region" {
  description = "Cloud region."
  type        = string
  default     = "us-central1"
}

# Asn. Replace mock values only in an approved lab.
variable "asn" {
  description = "Asn."
  type        = number
  default     = 64514
  validation {
    condition     = floor(var.asn) == var.asn && ((var.asn >= 64512 && var.asn <= 65534) || (var.asn >= 4200000000 && var.asn <= 4294967294))
    error_message = "Choose a private ASN; integer and peer compatibility require review."
  }
}

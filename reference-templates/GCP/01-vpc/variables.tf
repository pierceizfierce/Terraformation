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
  default     = "atlas-lab-vpc"
}

# Routing mode. Replace mock values only in an approved lab.
variable "routing_mode" {
  description = "Routing mode."
  type        = string
  default     = "REGIONAL"
}

# Mtu. Replace mock values only in an approved lab.
variable "mtu" {
  description = "Mtu."
  type        = number
  default     = 1460
}

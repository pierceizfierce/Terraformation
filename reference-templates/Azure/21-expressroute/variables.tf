# Disabled by default to prevent accidental resource creation.
variable "enable_lab" {
  description = "Enable an approved isolated lab plan; not deployment approval."
  type        = bool
  default     = false
}

# Explicit Azure subscription UUID. Replace mock values only in an approved lab.
variable "subscription_id" {
  description = "Explicit Azure subscription UUID."
  type        = string
  default     = "00000000-0000-0000-0000-000000000001"
}

# Resource name within your approved naming standard. Replace mock values only in an approved lab.
variable "name" {
  description = "Resource name within your approved naming standard."
  type        = string
  default     = "atlas-er-lab"
}

# Existing Azure resource group. Replace mock values only in an approved lab.
variable "resource_group" {
  description = "Existing Azure resource group."
  type        = string
  default     = "atlas-lab-rg"
}

# Azure location. Replace mock values only in an approved lab.
variable "location" {
  description = "Azure location."
  type        = string
  default     = "eastus2"
}

# Provider name. Replace mock values only in an approved lab.
variable "provider_name" {
  description = "Provider name."
  type        = string
  default     = "Equinix"
}

# Peering location. Replace mock values only in an approved lab.
variable "peering_location" {
  description = "Peering location."
  type        = string
  default     = "Washington DC"
}

# Bandwidth mbps. Replace mock values only in an approved lab.
variable "bandwidth_mbps" {
  description = "Bandwidth mbps."
  type        = number
  default     = 50
}

variable "tags" {
  description = "Non-sensitive ownership and environment labels."
  type        = map(string)
  default     = { Environment = "lab", ManagedBy = "terraform" }
}

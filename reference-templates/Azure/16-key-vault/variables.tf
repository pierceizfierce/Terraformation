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
  default     = "atlasdemo-vault"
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

# Tenant id. Replace mock values only in an approved lab.
variable "tenant_id" {
  description = "Tenant id."
  type        = string
  default     = "11111111-2222-4333-8444-555555555555"
}

variable "tags" {
  description = "Non-sensitive ownership and environment labels."
  type        = map(string)
  default     = { Environment = "lab", ManagedBy = "terraform" }
}

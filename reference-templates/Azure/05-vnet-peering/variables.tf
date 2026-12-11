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
  default     = "atlas-peer"
}

# Existing Azure resource group. Replace mock values only in an approved lab.
variable "resource_group" {
  description = "Existing Azure resource group."
  type        = string
  default     = "atlas-lab-rg"
}

# Vnet name. Replace mock values only in an approved lab.
variable "vnet_name" {
  description = "Vnet name."
  type        = string
  default     = "atlas-hub-vnet"
}

# Remote vnet id. Replace mock values only in an approved lab.
variable "remote_vnet_id" {
  description = "Remote vnet id."
  type        = string
  default     = "/subscriptions/00000000-0000-0000-0000-000000000001/resourceGroups/atlas-lab-rg/providers/Microsoft.Network/virtualNetworks/atlas-spoke-vnet"
}

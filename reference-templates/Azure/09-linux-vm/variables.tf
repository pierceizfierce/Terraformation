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
  default     = "atlas-private-vm"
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

# Nic id. Replace mock values only in an approved lab.
variable "nic_id" {
  description = "Nic id."
  type        = string
  default     = "/subscriptions/00000000-0000-0000-0000-000000000001/resourceGroups/atlas-lab-rg/providers/Microsoft.Network/networkInterfaces/atlas-private-nic"
}

# Size. Replace mock values only in an approved lab.
variable "size" {
  description = "Size."
  type        = string
  default     = "Standard_D2s_v5"
}

# Admin username. Replace mock values only in an approved lab.
variable "admin_username" {
  description = "Admin username."
  type        = string
  default     = "atlasadmin"
}

# Ssh public key. Replace mock values only in an approved lab.
variable "ssh_public_key" {
  description = "Ssh public key."
  type        = string
  default     = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAABAgMEBQYHCAkKCwwNDg8QERITFBUWFxgZGhscHR4f mock-only"
}

variable "tags" {
  description = "Non-sensitive ownership and environment labels."
  type        = map(string)
  default     = { Environment = "lab", ManagedBy = "terraform" }
}

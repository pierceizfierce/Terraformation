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
  default     = "atlas-vnet-flow"
}

# Existing Azure resource group. Replace mock values only in an approved lab.
variable "resource_group" {
  description = "Existing Azure resource group."
  type        = string
  default     = "NetworkWatcherRG"
}

# Network watcher name. Replace mock values only in an approved lab.
variable "network_watcher_name" {
  description = "Network watcher name."
  type        = string
  default     = "NetworkWatcher_eastus2"
}

# Vnet id. Replace mock values only in an approved lab.
variable "vnet_id" {
  description = "Vnet id."
  type        = string
  default     = "/subscriptions/00000000-0000-0000-0000-000000000001/resourceGroups/atlas-lab-rg/providers/Microsoft.Network/virtualNetworks/atlas-hub"
}

# Storage account id. Replace mock values only in an approved lab.
variable "storage_account_id" {
  description = "Storage account id."
  type        = string
  default     = "/subscriptions/00000000-0000-0000-0000-000000000001/resourceGroups/atlas-lab-rg/providers/Microsoft.Storage/storageAccounts/atlasflowlogs"
}

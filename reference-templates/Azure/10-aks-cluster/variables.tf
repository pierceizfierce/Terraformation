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
  default     = "atlas-aks"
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

# Identity id. Replace mock values only in an approved lab.
variable "identity_id" {
  description = "Identity id."
  type        = string
  default     = "/subscriptions/00000000-0000-0000-0000-000000000001/resourceGroups/atlas-lab-rg/providers/Microsoft.ManagedIdentity/userAssignedIdentities/atlas-aks"
}

# Subnet id. Replace mock values only in an approved lab.
variable "subnet_id" {
  description = "Subnet id."
  type        = string
  default     = "/subscriptions/00000000-0000-0000-0000-000000000001/resourceGroups/atlas-lab-rg/providers/Microsoft.Network/virtualNetworks/atlas-hub/subnets/aks-nodes"
}

# Admin group id. Replace mock values only in an approved lab.
variable "admin_group_id" {
  description = "Admin group id."
  type        = string
  default     = "11111111-2222-4333-8444-555555555555"
}

# Pod cidr. Replace mock values only in an approved lab.
variable "pod_cidr" {
  description = "Pod cidr."
  type        = string
  default     = "10.244.0.0/16"
  validation {
    condition     = can(cidrnetmask(var.pod_cidr)) && try(cidrhost(var.pod_cidr, 0) == split("/", var.pod_cidr)[0], false) && !endswith(var.pod_cidr, "/0")
    error_message = "Use a non-default canonical IPv4 CIDR."
  }
}

# Service cidr. Replace mock values only in an approved lab.
variable "service_cidr" {
  description = "Service cidr."
  type        = string
  default     = "10.96.0.0/16"
  validation {
    condition     = can(cidrnetmask(var.service_cidr)) && try(cidrhost(var.service_cidr, 0) == split("/", var.service_cidr)[0], false) && !endswith(var.service_cidr, "/0")
    error_message = "Use a non-default canonical IPv4 CIDR."
  }
}

# Node count. Replace mock values only in an approved lab.
variable "node_count" {
  description = "Node count."
  type        = number
  default     = 2
  validation {
    condition     = var.node_count >= 1 && var.node_count <= 4 && floor(var.node_count) == var.node_count
    error_message = "Choose one to four nodes for the reference lab."
  }
}

# Vm size. Replace mock values only in an approved lab.
variable "vm_size" {
  description = "Vm size."
  type        = string
  default     = "Standard_D4s_v5"
}

variable "tags" {
  description = "Non-sensitive ownership and environment labels."
  type        = map(string)
  default     = { Environment = "lab", ManagedBy = "terraform" }
}

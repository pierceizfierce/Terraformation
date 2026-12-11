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
  default     = "atlas-private-subnet"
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

# Canonical IPv4 range. Replace mock values only in an approved lab.
variable "cidr" {
  description = "Canonical IPv4 range."
  type        = string
  default     = "10.20.10.0/24"
  validation {
    condition     = can(cidrnetmask(var.cidr)) && try(cidrhost(var.cidr, 0) == split("/", var.cidr)[0], false) && !endswith(var.cidr, "/0")
    error_message = "Use a non-default canonical IPv4 CIDR."
  }
}

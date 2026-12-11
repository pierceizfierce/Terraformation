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
  default     = "atlas-app-nsg"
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

# Approved ingress client CIDR (not default route). Replace mock values only in an approved lab.
variable "source_cidr" {
  description = "Approved ingress client CIDR (not default route)."
  type        = string
  default     = "10.10.10.0/24"
  validation {
    condition     = can(cidrnetmask(var.source_cidr)) && try(cidrhost(var.source_cidr, 0) == split("/", var.source_cidr)[0], false) && !endswith(var.source_cidr, "/0")
    error_message = "Use a non-default canonical IPv4 CIDR."
  }
}

# Approved TCP port 1-65535. Replace mock values only in an approved lab.
variable "port" {
  description = "Approved TCP port 1-65535."
  type        = number
  default     = 443
  validation {
    condition     = var.port >= 1 && var.port <= 65535 && floor(var.port) == var.port
    error_message = "Choose an integer TCP port from 1 to 65535."
  }
}

# Provider-specific route or rule priority. Replace mock values only in an approved lab.
variable "priority" {
  description = "Provider-specific route or rule priority."
  type        = number
  default     = 200
}

variable "tags" {
  description = "Non-sensitive ownership and environment labels."
  type        = map(string)
  default     = { Environment = "lab", ManagedBy = "terraform" }
}

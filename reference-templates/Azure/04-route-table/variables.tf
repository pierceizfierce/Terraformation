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
  default     = "atlas-hybrid-rt"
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

# Approved hybrid destination CIDR (not default route). Replace mock values only in an approved lab.
variable "destination_cidr" {
  description = "Approved hybrid destination CIDR (not default route)."
  type        = string
  default     = "10.60.0.0/16"
  validation {
    condition     = can(cidrnetmask(var.destination_cidr)) && try(cidrhost(var.destination_cidr, 0) == split("/", var.destination_cidr)[0], false) && !endswith(var.destination_cidr, "/0")
    error_message = "Use a non-default canonical IPv4 CIDR."
  }
}

# Approved routing appliance IPv4 address. Replace mock values only in an approved lab.
variable "next_hop_ip" {
  description = "Approved routing appliance IPv4 address."
  type        = string
  default     = "10.20.1.4"
  validation {
    condition     = can(cidrnetmask("${var.next_hop_ip}/32"))
    error_message = "Enter an IPv4 next hop."
  }
}

variable "tags" {
  description = "Non-sensitive ownership and environment labels."
  type        = map(string)
  default     = { Environment = "lab", ManagedBy = "terraform" }
}

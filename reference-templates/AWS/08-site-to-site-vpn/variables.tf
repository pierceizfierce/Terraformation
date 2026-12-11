# Disabled by default to prevent accidental resource creation.
variable "enable_lab" {
  description = "Enable an approved isolated lab plan; not deployment approval."
  type        = bool
  default     = false
}

# Cloud region. Replace mock values only in an approved lab.
variable "region" {
  description = "Cloud region."
  type        = string
  default     = "us-east-1"
}

# Resource name within your approved naming standard. Replace mock values only in an approved lab.
variable "name" {
  description = "Resource name within your approved naming standard."
  type        = string
  default     = "atlas-hybrid-vpn"
}

# Customer gateway id. Replace mock values only in an approved lab.
variable "customer_gateway_id" {
  description = "Customer gateway id."
  type        = string
  default     = "cgw-0123456789abcdef0"
}

# Transit gateway id. Replace mock values only in an approved lab.
variable "transit_gateway_id" {
  description = "Transit gateway id."
  type        = string
  default     = "tgw-0123456789abcdef0"
}

# Local cidr. Replace mock values only in an approved lab.
variable "local_cidr" {
  description = "Local cidr."
  type        = string
  default     = "10.60.0.0/16"
  validation {
    condition     = can(cidrnetmask(var.local_cidr)) && try(cidrhost(var.local_cidr, 0) == split("/", var.local_cidr)[0], false) && !endswith(var.local_cidr, "/0")
    error_message = "Use a non-default canonical IPv4 CIDR."
  }
}

# Remote cidr. Replace mock values only in an approved lab.
variable "remote_cidr" {
  description = "Remote cidr."
  type        = string
  default     = "10.10.0.0/16"
  validation {
    condition     = can(cidrnetmask(var.remote_cidr)) && try(cidrhost(var.remote_cidr, 0) == split("/", var.remote_cidr)[0], false) && !endswith(var.remote_cidr, "/0")
    error_message = "Use a non-default canonical IPv4 CIDR."
  }
}

variable "tags" {
  description = "Non-sensitive ownership and environment labels."
  type        = map(string)
  default     = { Environment = "lab", ManagedBy = "terraform" }
}

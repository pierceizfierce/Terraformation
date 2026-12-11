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
  default     = "atlas-hybrid-rt"
}

# Existing VPC resource ID. Replace mock values only in an approved lab.
variable "vpc_id" {
  description = "Existing VPC resource ID."
  type        = string
  default     = "vpc-0123456789abcdef0"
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

# Transit gateway id. Replace mock values only in an approved lab.
variable "transit_gateway_id" {
  description = "Transit gateway id."
  type        = string
  default     = "tgw-0123456789abcdef0"
}

variable "tags" {
  description = "Non-sensitive ownership and environment labels."
  type        = map(string)
  default     = { Environment = "lab", ManagedBy = "terraform" }
}

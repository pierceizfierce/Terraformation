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
  default     = "atlas-private-subnet"
}

# Existing VPC resource ID. Replace mock values only in an approved lab.
variable "vpc_id" {
  description = "Existing VPC resource ID."
  type        = string
  default     = "vpc-0123456789abcdef0"
}

# Canonical IPv4 range. Replace mock values only in an approved lab.
variable "cidr" {
  description = "Canonical IPv4 range."
  type        = string
  default     = "10.10.10.0/24"
  validation {
    condition     = can(cidrnetmask(var.cidr)) && try(cidrhost(var.cidr, 0) == split("/", var.cidr)[0], false) && !endswith(var.cidr, "/0")
    error_message = "Use a non-default canonical IPv4 CIDR."
  }
}

# AWS zone in selected region. Replace mock values only in an approved lab.
variable "availability_zone" {
  description = "AWS zone in selected region."
  type        = string
  default     = "us-east-1a"
}

variable "tags" {
  description = "Non-sensitive ownership and environment labels."
  type        = map(string)
  default     = { Environment = "lab", ManagedBy = "terraform" }
}

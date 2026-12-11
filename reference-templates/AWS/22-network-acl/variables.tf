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
  default     = "atlas-app-nacl"
}

# Existing VPC resource ID. Replace mock values only in an approved lab.
variable "vpc_id" {
  description = "Existing VPC resource ID."
  type        = string
  default     = "vpc-0123456789abcdef0"
}

# Client cidr. Replace mock values only in an approved lab.
variable "client_cidr" {
  description = "Client cidr."
  type        = string
  default     = "10.60.10.0/24"
  validation {
    condition     = can(cidrnetmask(var.client_cidr)) && try(cidrhost(var.client_cidr, 0) == split("/", var.client_cidr)[0], false) && !endswith(var.client_cidr, "/0")
    error_message = "Use a non-default canonical IPv4 CIDR."
  }
}

variable "tags" {
  description = "Non-sensitive ownership and environment labels."
  type        = map(string)
  default     = { Environment = "lab", ManagedBy = "terraform" }
}

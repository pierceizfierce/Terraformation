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
  default     = "atlas-app-sg"
}

# Existing VPC resource ID. Replace mock values only in an approved lab.
variable "vpc_id" {
  description = "Existing VPC resource ID."
  type        = string
  default     = "vpc-0123456789abcdef0"
}

# Approved ingress client CIDR (not default route). Replace mock values only in an approved lab.
variable "source_cidr" {
  description = "Approved ingress client CIDR (not default route)."
  type        = string
  default     = "10.20.10.0/24"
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

variable "tags" {
  description = "Non-sensitive ownership and environment labels."
  type        = map(string)
  default     = { Environment = "lab", ManagedBy = "terraform" }
}

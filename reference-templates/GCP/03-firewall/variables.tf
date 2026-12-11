# Disabled by default to prevent accidental resource creation.
variable "enable_lab" {
  description = "Enable an approved isolated lab plan; not deployment approval."
  type        = bool
  default     = false
}

# Explicit GCP project ID. Replace mock values only in an approved lab.
variable "project_id" {
  description = "Explicit GCP project ID."
  type        = string
  default     = "atlas-demo-project"
}

# Resource name within your approved naming standard. Replace mock values only in an approved lab.
variable "name" {
  description = "Resource name within your approved naming standard."
  type        = string
  default     = "atlas-app-allow"
}

# Existing GCP VPC name or self-link. Replace mock values only in an approved lab.
variable "network" {
  description = "Existing GCP VPC name or self-link."
  type        = string
  default     = "atlas-lab-vpc"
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

# Provider-specific route or rule priority. Replace mock values only in an approved lab.
variable "priority" {
  description = "Provider-specific route or rule priority."
  type        = number
  default     = 1000
}

# Target tag. Replace mock values only in an approved lab.
variable "target_tag" {
  description = "Target tag."
  type        = string
  default     = "atlas-app"
}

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
  default     = "atlas-hybrid-route"
}

# Existing GCP VPC name or self-link. Replace mock values only in an approved lab.
variable "network" {
  description = "Existing GCP VPC name or self-link."
  type        = string
  default     = "atlas-lab-vpc"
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
  default     = "10.30.1.4"
  validation {
    condition     = can(cidrnetmask("${var.next_hop_ip}/32"))
    error_message = "Enter an IPv4 next hop."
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
  default     = "atlas-hybrid"
}

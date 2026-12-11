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
  default     = "atlas-nat"
}

# Subnet id. Replace mock values only in an approved lab.
variable "subnet_id" {
  description = "Subnet id."
  type        = string
  default     = "subnet-0123456789abcdef0"
}

# Allocation id. Replace mock values only in an approved lab.
variable "allocation_id" {
  description = "Allocation id."
  type        = string
  default     = "eipalloc-0123456789abcdef0"
}

variable "tags" {
  description = "Non-sensitive ownership and environment labels."
  type        = map(string)
  default     = { Environment = "lab", ManagedBy = "terraform" }
}

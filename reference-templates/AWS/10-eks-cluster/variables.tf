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
  default     = "atlas-eks"
}

# Role arn. Replace mock values only in an approved lab.
variable "role_arn" {
  description = "Role arn."
  type        = string
  default     = "arn:aws:iam::111122223333:role/atlas-eks-cluster"
}

# Subnet a. Replace mock values only in an approved lab.
variable "subnet_a" {
  description = "Subnet a."
  type        = string
  default     = "subnet-0123456789abcdef0"
}

# Subnet b. Replace mock values only in an approved lab.
variable "subnet_b" {
  description = "Subnet b."
  type        = string
  default     = "subnet-1123456789abcdef0"
}

variable "tags" {
  description = "Non-sensitive ownership and environment labels."
  type        = map(string)
  default     = { Environment = "lab", ManagedBy = "terraform" }
}

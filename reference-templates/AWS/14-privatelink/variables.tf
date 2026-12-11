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
  default     = "atlas-ssm-endpoint"
}

# Existing VPC resource ID. Replace mock values only in an approved lab.
variable "vpc_id" {
  description = "Existing VPC resource ID."
  type        = string
  default     = "vpc-0123456789abcdef0"
}

# Subnet id. Replace mock values only in an approved lab.
variable "subnet_id" {
  description = "Subnet id."
  type        = string
  default     = "subnet-0123456789abcdef0"
}

# Security group id. Replace mock values only in an approved lab.
variable "security_group_id" {
  description = "Security group id."
  type        = string
  default     = "sg-0123456789abcdef0"
}

# Service name. Replace mock values only in an approved lab.
variable "service_name" {
  description = "Service name."
  type        = string
  default     = "com.amazonaws.us-east-1.ssm"
}

variable "tags" {
  description = "Non-sensitive ownership and environment labels."
  type        = map(string)
  default     = { Environment = "lab", ManagedBy = "terraform" }
}

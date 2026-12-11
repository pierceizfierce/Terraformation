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
  default     = "atlas-private-ec2"
}

# Ami id. Replace mock values only in an approved lab.
variable "ami_id" {
  description = "Ami id."
  type        = string
  default     = "ami-0123456789abcdef0"
}

# Instance type. Replace mock values only in an approved lab.
variable "instance_type" {
  description = "Instance type."
  type        = string
  default     = "t3.micro"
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

# Instance profile. Replace mock values only in an approved lab.
variable "instance_profile" {
  description = "Instance profile."
  type        = string
  default     = "atlas-ssm-profile"
}

variable "tags" {
  description = "Non-sensitive ownership and environment labels."
  type        = map(string)
  default     = { Environment = "lab", ManagedBy = "terraform" }
}

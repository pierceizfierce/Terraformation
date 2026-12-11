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
  default     = "atlas-vpc-flow-logs"
}

# Existing VPC resource ID. Replace mock values only in an approved lab.
variable "vpc_id" {
  description = "Existing VPC resource ID."
  type        = string
  default     = "vpc-0123456789abcdef0"
}

# Log group arn. Replace mock values only in an approved lab.
variable "log_group_arn" {
  description = "Log group arn."
  type        = string
  default     = "arn:aws:logs:us-east-1:111122223333:log-group:/atlas/vpc-flow-logs"
}

# Iam role arn. Replace mock values only in an approved lab.
variable "iam_role_arn" {
  description = "Iam role arn."
  type        = string
  default     = "arn:aws:iam::111122223333:role/atlas-flow-log-writer"
}

variable "tags" {
  description = "Non-sensitive ownership and environment labels."
  type        = map(string)
  default     = { Environment = "lab", ManagedBy = "terraform" }
}

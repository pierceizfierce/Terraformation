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
  default     = "atlas-peer"
}

# Existing VPC resource ID. Replace mock values only in an approved lab.
variable "vpc_id" {
  description = "Existing VPC resource ID."
  type        = string
  default     = "vpc-0123456789abcdef0"
}

# Peer vpc id. Replace mock values only in an approved lab.
variable "peer_vpc_id" {
  description = "Peer vpc id."
  type        = string
  default     = "vpc-1123456789abcdef0"
}

variable "tags" {
  description = "Non-sensitive ownership and environment labels."
  type        = map(string)
  default     = { Environment = "lab", ManagedBy = "terraform" }
}

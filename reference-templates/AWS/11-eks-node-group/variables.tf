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
  default     = "atlas-apps"
}

# Cluster name. Replace mock values only in an approved lab.
variable "cluster_name" {
  description = "Cluster name."
  type        = string
  default     = "atlas-eks"
}

# Node role arn. Replace mock values only in an approved lab.
variable "node_role_arn" {
  description = "Node role arn."
  type        = string
  default     = "arn:aws:iam::111122223333:role/atlas-eks-node"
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

# Instance type. Replace mock values only in an approved lab.
variable "instance_type" {
  description = "Instance type."
  type        = string
  default     = "t3.medium"
}

# Node count. Replace mock values only in an approved lab.
variable "node_count" {
  description = "Node count."
  type        = number
  default     = 2
  validation {
    condition     = var.node_count >= 1 && var.node_count <= 4 && floor(var.node_count) == var.node_count
    error_message = "Choose one to four nodes for the reference lab."
  }
}

variable "tags" {
  description = "Non-sensitive ownership and environment labels."
  type        = map(string)
  default     = { Environment = "lab", ManagedBy = "terraform" }
}

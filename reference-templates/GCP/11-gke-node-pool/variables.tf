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
  default     = "apps"
}

# Cluster name. Replace mock values only in an approved lab.
variable "cluster_name" {
  description = "Cluster name."
  type        = string
  default     = "atlas-gke"
}

# Zone. Replace mock values only in an approved lab.
variable "zone" {
  description = "Zone."
  type        = string
  default     = "us-central1-a"
}

# Machine type. Replace mock values only in an approved lab.
variable "machine_type" {
  description = "Machine type."
  type        = string
  default     = "e2-standard-2"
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

# Service account. Replace mock values only in an approved lab.
variable "service_account" {
  description = "Service account."
  type        = string
  default     = "atlas-gke@atlas-demo-project.iam.gserviceaccount.com"
}

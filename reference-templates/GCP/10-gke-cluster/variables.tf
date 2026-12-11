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
  default     = "atlas-gke"
}

# Zone. Replace mock values only in an approved lab.
variable "zone" {
  description = "Zone."
  type        = string
  default     = "us-central1-a"
}

# Existing GCP VPC name or self-link. Replace mock values only in an approved lab.
variable "network" {
  description = "Existing GCP VPC name or self-link."
  type        = string
  default     = "projects/atlas-demo-project/global/networks/atlas-hub"
}

# Subnetwork. Replace mock values only in an approved lab.
variable "subnetwork" {
  description = "Subnetwork."
  type        = string
  default     = "projects/atlas-demo-project/regions/us-central1/subnetworks/atlas-private"
}

# Pod range name. Replace mock values only in an approved lab.
variable "pod_range_name" {
  description = "Pod range name."
  type        = string
  default     = "gke-pods"
}

# Service range name. Replace mock values only in an approved lab.
variable "service_range_name" {
  description = "Service range name."
  type        = string
  default     = "gke-services"
}

# Master cidr. Replace mock values only in an approved lab.
variable "master_cidr" {
  description = "Master cidr."
  type        = string
  default     = "172.16.100.0/28"
  validation {
    condition     = can(cidrnetmask(var.master_cidr)) && try(cidrhost(var.master_cidr, 0) == split("/", var.master_cidr)[0], false) && !endswith(var.master_cidr, "/0")
    error_message = "Use a non-default canonical IPv4 CIDR."
  }
}

# Service account. Replace mock values only in an approved lab.
variable "service_account" {
  description = "Service account."
  type        = string
  default     = "atlas-gke@atlas-demo-project.iam.gserviceaccount.com"
}

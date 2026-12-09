variable "project_id" {
  description = "Existing billing-enabled GCP project ID"
  type        = string
}
variable "region" {
  type    = string
  default = "us-central1"
}
variable "zone" {
  type    = string
  default = "us-central1-a"
}
variable "admin_cidr" {
  description = "Trusted administrator public IPv4 address in /32 notation"
  type        = string
  validation {
    condition     = can(cidrnetmask(var.admin_cidr)) && endswith(var.admin_cidr, "/32")
    error_message = "Administrator access requires a valid IPv4 /32 CIDR."
  }
}
variable "node_count" {
  type    = number
  default = 1
  validation {
    condition     = var.node_count >= 1 && floor(var.node_count) == var.node_count
    error_message = "Node count must be a positive integer."
  }
}
variable "machine_type" {
  type    = string
  default = "e2-medium"
}
variable "node_cidr" {
  type    = string
  default = "10.10.0.0/24"
}
variable "pod_cidr" {
  type    = string
  default = "10.20.0.0/16"
}
variable "service_cidr" {
  type    = string
  default = "10.30.0.0/20"
}
variable "control_plane_cidr" {
  type    = string
  default = "172.16.0.0/28"
}

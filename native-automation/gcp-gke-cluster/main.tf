terraform {
  required_version = ">= 1.7.0, < 2.0.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "7.9.0"
    }
  }
}
provider "google" {
  project = var.project_id
  region  = var.region
}

variable "project_id" {
  type        = string
  description = "Existing GCP project; authenticate using ADC or federated workload identity."
}
variable "region" {
  type    = string
  default = "us-central1"
}
variable "zone" {
  type    = string
  default = "us-central1-a"
}
variable "network_id" {
  type        = string
  description = "Existing VPC self-link."
}
variable "subnetwork_id" {
  type        = string
  description = "Existing regional subnet self-link with named pod/service secondary ranges."
}
variable "pod_range_name" {
  type    = string
  default = "gke-pods"
}
variable "service_range_name" {
  type    = string
  default = "gke-services"
}
variable "node_service_account" {
  type        = string
  description = "Dedicated existing node identity, granted only required permissions."
}
variable "name" {
  type    = string
  default = "atlas-gke-lab"
}
variable "master_cidr" {
  type    = string
  default = "172.16.100.0/28"
  validation {
    condition     = can(cidrnetmask(var.master_cidr)) && endswith(var.master_cidr, "/28")
    error_message = "Supply an unused IPv4 /28 for the control plane."
  }
}
variable "node_count" {
  type    = number
  default = 2
  validation {
    condition     = var.node_count >= 1 && var.node_count <= 4 && floor(var.node_count) == var.node_count
    error_message = "Use 1-4 nodes for the zonal lab."
  }
}

# Reuse an approved VPC, subnet, secondary ranges, and egress design.
resource "google_container_cluster" "lab" {
  name                     = var.name
  location                 = var.zone
  network                  = var.network_id
  subnetwork               = var.subnetwork_id
  networking_mode          = "VPC_NATIVE"
  remove_default_node_pool = true
  initial_node_count       = 1
  deletion_protection      = true
  datapath_provider        = "ADVANCED_DATAPATH"
  enable_shielded_nodes    = true

  private_cluster_config {
    enable_private_nodes    = true
    enable_private_endpoint = true
    master_ipv4_cidr_block  = var.master_cidr
  }
  ip_allocation_policy {
    cluster_secondary_range_name  = var.pod_range_name
    services_secondary_range_name = var.service_range_name
  }
  release_channel {
    channel = "REGULAR"
  }
  workload_identity_config {
    workload_pool = "${var.project_id}.svc.id.goog"
  }
  node_config {
    service_account = var.node_service_account
    oauth_scopes    = ["https://www.googleapis.com/auth/cloud-platform"]
  }
  lifecycle {
    precondition {
      condition     = startswith(var.zone, "${var.region}-")
      error_message = "Cluster zone must match the subnet region."
    }
  }
}

resource "google_container_node_pool" "apps" {
  name       = "apps"
  location   = var.zone
  cluster    = google_container_cluster.lab.name
  node_count = var.node_count

  node_config {
    machine_type    = "e2-standard-2"
    disk_size_gb    = 30
    disk_type       = "pd-balanced"
    service_account = var.node_service_account
    oauth_scopes    = ["https://www.googleapis.com/auth/cloud-platform"]
    workload_metadata_config {
      mode = "GKE_METADATA"
    }
    shielded_instance_config {
      enable_secure_boot          = true
      enable_integrity_monitoring = true
    }
  }
  management {
    auto_repair  = true
    auto_upgrade = true
  }
}
output "cluster_name" { value = google_container_cluster.lab.name }
output "cluster_location" { value = google_container_cluster.lab.location }

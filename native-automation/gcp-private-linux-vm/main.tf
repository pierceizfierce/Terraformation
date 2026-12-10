terraform {
  required_version = ">= 1.7.0, < 2.0.0"
  required_providers {
    google = { source = "hashicorp/google", version = "7.9.0" }
  }
}
provider "google" {
  project = var.project_id
  region  = var.region
}
variable "project_id" { type = string }
variable "region" { type = string }
variable "zone" { type = string }
variable "network_id" { type = string }
variable "subnetwork_id" { type = string }
variable "node_service_account" { type = string }
variable "name" {
  type    = string
  default = "atlas-private-vm"
  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,45}[a-z0-9]$", var.name))
    error_message = "Use a short lowercase VM name."
  }
}
variable "management_cidr" {
  type    = string
  default = "10.60.10.0/24"
  validation {
    condition     = can(cidrnetmask(var.management_cidr)) && !endswith(var.management_cidr, "/0") && try(cidrhost(var.management_cidr, 0) == split("/", var.management_cidr)[0], false)
    error_message = "Use approved non-default canonical IPv4 management CIDR."
  }
}
locals { tag = "${var.name}-ssh" }
# Create only one targeted ingress allowance. Existing firewall policies may be broader.
resource "google_compute_firewall" "ssh" {
  name          = "${var.name}-ssh"
  network       = var.network_id
  direction     = "INGRESS"
  priority      = 1000
  source_ranges = [var.management_cidr]
  target_tags   = [local.tag]
  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
  log_config { metadata = "INCLUDE_ALL_METADATA" }
}
resource "google_compute_instance" "vm" {
  name                = var.name
  zone                = var.zone
  machine_type        = "e2-medium"
  tags                = [local.tag]
  deletion_protection = true
  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size  = 20
      type  = "pd-balanced"
    }
  }
  # No access_config block: no external IPv4 address.
  network_interface {
    subnetwork = var.subnetwork_id
  }
  metadata = {
    enable-oslogin         = "TRUE"
    block-project-ssh-keys = "TRUE"
    serial-port-enable     = "FALSE"
  }
  service_account {
    email  = var.node_service_account
    scopes = ["https://www.googleapis.com/auth/cloud-platform"]
  }
  shielded_instance_config {
    enable_secure_boot          = true
    enable_vtpm                 = true
    enable_integrity_monitoring = true
  }
  lifecycle {
    precondition {
      condition     = startswith(var.zone, "${var.region}-")
      error_message = "VM zone must be in the subnet region."
    }
  }
}
output "private_ip" { value = google_compute_instance.vm.network_interface[0].network_ip }

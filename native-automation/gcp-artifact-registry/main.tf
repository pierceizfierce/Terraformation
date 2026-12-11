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
variable "project_id" {
  type = string
}
variable "region" {
  type    = string
  default = "us-central1"
}
variable "repository_id" {
  type    = string
  default = "atlas-containers"
  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,50}[a-z0-9]$", var.repository_id))
    error_message = "Use a lowercase repository ID."
  }
}
variable "reader_service_account" {
  type = string
  validation {
    condition     = can(regex("^[^@]+@[^@]+[.]iam[.]gserviceaccount[.]com$", var.reader_service_account))
    error_message = "Supply an existing service account email, not a credential."
  }
}
# Immutable tags reduce the risk of silently replacing a reviewed release.
resource "google_artifact_registry_repository" "containers" {
  location      = var.region
  repository_id = var.repository_id
  description   = "Private Docker repository for reviewed container images"
  format        = "DOCKER"
  docker_config { immutable_tags = true }
  labels = { managed_by = "terraform", purpose = "network-lab" }
}
# The reader identity receives pull access at repository scope, not project-wide roles.
resource "google_artifact_registry_repository_iam_member" "reader" {
  project    = var.project_id
  location   = google_artifact_registry_repository.containers.location
  repository = google_artifact_registry_repository.containers.repository_id
  role       = "roles/artifactregistry.reader"
  member     = "serviceAccount:${var.reader_service_account}"
}
output "repository_url" {
  value = "${var.region}-docker.pkg.dev/${var.project_id}/${var.repository_id}"
}

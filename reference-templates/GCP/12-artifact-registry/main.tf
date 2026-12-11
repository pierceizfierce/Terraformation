# Repository requires narrowly scoped IAM reader/writer grants; immutable tags prevent tag replacement. Review vulnerability scanning and private client access separately.
resource "google_artifact_registry_repository" "example" {
  count         = var.enable_lab ? 1 : 0
  location      = var.region
  repository_id = var.name
  description   = "Private Docker image repository"
  format        = "DOCKER"
  docker_config { immutable_tags = true }
  labels = { managed_by = "terraform", purpose = "lab" }
}

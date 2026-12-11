mock_provider "google" {}
variables {
  project_id             = "atlas-example-lab"
  reader_service_account = "gke-nodes@atlas-example-lab.iam.gserviceaccount.com"
}
run "restricted_registry" {
  command = plan
  assert {
    condition     = google_artifact_registry_repository.containers.docker_config[0].immutable_tags
    error_message = "Tags must be immutable."
  }
  assert {
    condition     = google_artifact_registry_repository_iam_member.reader.role == "roles/artifactregistry.reader"
    error_message = "Grant only repository read access."
  }
}
run "reject_non_service_account" {
  command = plan
  variables { reader_service_account = "user@example.com" }
  expect_failures = [var.reader_service_account]
}

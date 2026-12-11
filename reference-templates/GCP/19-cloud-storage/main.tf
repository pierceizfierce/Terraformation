# Private GCS bucket, Google-managed encryption by default. Configure CMEK or retention only after review, narrowly scoped IAM and private client access. No object payloads uploaded.
resource "google_storage_bucket" "example" {
  count                       = var.enable_lab ? 1 : 0
  name                        = var.name
  location                    = var.location
  storage_class               = "STANDARD"
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"
  force_destroy               = false
  versioning { enabled = true }
  labels = { managed_by = "terraform", environment = "lab" }
}

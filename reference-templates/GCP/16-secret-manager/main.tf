# Secret metadata only; no payload/version. Existing regional CMEK with correct Secret Manager service agent permission and approved location needed. Configure secret-level IAM and rotation separately.
resource "google_secret_manager_secret" "example" {
  count     = var.enable_lab ? 1 : 0
  secret_id = var.name
  replication {
    user_managed {
      replicas {
        location = var.location
        customer_managed_encryption { kms_key_name = var.kms_key_name }
      }
    }
  }
  labels = { managed_by = "terraform", environment = "lab" }
}

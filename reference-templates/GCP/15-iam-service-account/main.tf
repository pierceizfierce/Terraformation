# Service account only; no IAM grants or long-lived keys. Prefer workload identity federation or attached identity and restrict impersonation.
resource "google_service_account" "example" {
  count        = var.enable_lab ? 1 : 0
  account_id   = var.name
  display_name = "Dedicated workload service account"
  description  = "Identity only; grant narrowly scoped roles separately"
}

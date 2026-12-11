# Requires explicitly approved StorageClass with encryption, reclaim/retention, topology and backup policy. Pending can be normal with WaitForFirstConsumer. Never delete a bound PVC for troubleshooting; data restore and retention require approval.
resource "kubernetes_persistent_volume_claim_v1" "example" {
  count = var.enable_lab ? 1 : 0
  metadata {
    name      = var.name
    namespace = var.namespace
  }
  spec {
    access_modes       = ["ReadWriteOnce"]
    storage_class_name = var.storage_class
    volume_mode        = "Filesystem"
    resources { requests = { storage = var.size } }
  }
  wait_until_bound = false
}

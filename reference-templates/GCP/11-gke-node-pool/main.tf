# Requires existing private GKE cluster with workload identity enabled, dedicated identity and private subnet egress. Fixed size; coordinate autoscaling separately.
resource "google_container_node_pool" "example" {
  count      = var.enable_lab ? 1 : 0
  name       = var.name
  location   = var.zone
  cluster    = var.cluster_name
  node_count = var.node_count
  node_config {
    machine_type    = var.machine_type
    disk_size_gb    = 30
    disk_type       = "pd-balanced"
    service_account = var.service_account
    oauth_scopes    = ["https://www.googleapis.com/auth/cloud-platform"]
    workload_metadata_config { mode = "GKE_METADATA" }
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

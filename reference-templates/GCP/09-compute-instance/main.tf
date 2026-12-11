# No access_config block; no external IPv4. Existing subnet, scoped node identity and authorized OS Login/SSH path required. Cloud-platform OAuth scope is constrained by IAM roles.
resource "google_compute_instance" "example" {
  count               = var.enable_lab ? 1 : 0
  name                = var.name
  zone                = var.zone
  machine_type        = var.machine_type
  deletion_protection = true
  boot_disk {
    initialize_params {
      image = var.image
      size  = 20
      type  = "pd-balanced"
    }
  }
  network_interface { subnetwork = var.subnetwork }
  metadata = { enable-oslogin = "TRUE", block-project-ssh-keys = "TRUE", serial-port-enable = "FALSE" }
  service_account {
    email  = var.service_account
    scopes = ["https://www.googleapis.com/auth/cloud-platform"]
  }
  shielded_instance_config {
    enable_secure_boot          = true
    enable_vtpm                 = true
    enable_integrity_monitoring = true
  }
}

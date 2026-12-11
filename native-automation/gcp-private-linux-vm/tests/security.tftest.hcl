mock_provider "google" {}
variables {
  project_id           = "atlas-example-lab"
  region               = "us-central1"
  zone                 = "us-central1-a"
  network_id           = "projects/atlas-example-lab/global/networks/atlas-vpc"
  subnetwork_id        = "projects/atlas-example-lab/regions/us-central1/subnetworks/atlas-workload"
  node_service_account = "vm-reader@atlas-example-lab.iam.gserviceaccount.com"
}
run "private_oslogin_vm" {
  command = plan
  assert {
    condition     = google_compute_instance.vm.metadata["enable-oslogin"] == "TRUE" && google_compute_instance.vm.deletion_protection && length(google_compute_instance.vm.network_interface[0].access_config) == 0
    error_message = "Require OS Login, deletion protection and no public IPv4."
  }
}
run "reject_any_source" {
  command = plan
  variables { management_cidr = "0.0.0.0/0" }
  expect_failures = [var.management_cidr]
}

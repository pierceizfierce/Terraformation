mock_provider "google" {}
variables {
  project_id           = "atlas-example-lab"
  network_id           = "projects/atlas-example-lab/global/networks/lab"
  subnetwork_id        = "projects/atlas-example-lab/regions/us-central1/subnetworks/lab"
  node_service_account = "gke-nodes@atlas-example-lab.iam.gserviceaccount.com"
}
run "private_cluster" {
  command = plan
  assert {
    condition     = google_container_cluster.lab.private_cluster_config[0].enable_private_nodes && google_container_cluster.lab.private_cluster_config[0].enable_private_endpoint
    error_message = "GKE worker nodes and control plane must be private."
  }
  assert {
    condition     = google_container_cluster.lab.deletion_protection && google_container_cluster.lab.enable_shielded_nodes
    error_message = "Deletion protection and Shielded Nodes are required."
  }
}
run "reject_bad_capacity" {
  command = plan
  variables { node_count = 0 }
  expect_failures = [var.node_count]
}

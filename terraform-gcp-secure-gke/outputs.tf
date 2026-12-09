output "cluster_name" {
  value = google_container_cluster.gke.name
}
output "cluster_location" {
  value = google_container_cluster.gke.location
}
output "vpc_name" {
  value = google_compute_network.vpc.name
}
output "subnet_cidr" {
  value = google_compute_subnetwork.subnet.ip_cidr_range
}
output "get_credentials_command" {
  value = "gcloud container clusters get-credentials ${google_container_cluster.gke.name} --zone ${var.zone} --project ${var.project_id}"
}

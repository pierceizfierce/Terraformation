# Enable required APIs; keep them enabled when the lab is destroyed.
resource "google_project_service" "apis" {
  for_each = toset([
    "compute.googleapis.com",
    "container.googleapis.com",
    "iam.googleapis.com"
  ])
  service            = each.value
  disable_on_destroy = false
}

# Global custom VPC with regional dynamic routing.
resource "google_compute_network" "vpc" {
  name                    = "gke-lab-vpc"
  auto_create_subnetworks = false
  routing_mode            = "REGIONAL"
  depends_on              = [google_project_service.apis]
}

# Regional subnet with separate alias-IP ranges for pods and services.
resource "google_compute_subnetwork" "subnet" {
  name                     = "gke-lab-subnet"
  region                   = var.region
  network                  = google_compute_network.vpc.id
  ip_cidr_range            = var.node_cidr
  private_ip_google_access = true
  secondary_ip_range {
    range_name    = "gke-pods"
    ip_cidr_range = var.pod_cidr
  }
  secondary_ip_range {
    range_name    = "gke-services"
    ip_cidr_range = var.service_cidr
  }
}

# Cloud Router hosts the distributed Cloud NAT configuration.
resource "google_compute_router" "router" {
  name    = "gke-lab-router"
  region  = var.region
  network = google_compute_network.vpc.id
}
resource "google_compute_router_nat" "nat" {
  name                               = "gke-lab-nat"
  router                             = google_compute_router.router.name
  region                             = var.region
  nat_ip_allocate_option             = "AUTO_ONLY"
  source_subnetwork_ip_ranges_to_nat = "LIST_OF_SUBNETWORKS"
  subnetwork {
    name                    = google_compute_subnetwork.subnet.id
    source_ip_ranges_to_nat = ["ALL_IP_RANGES"]
  }
  log_config {
    enable = true
    filter = "ERRORS_ONLY"
  }
}

# Dedicated worker identity, rather than the default Compute service account.
resource "google_service_account" "gke_nodes" {
  account_id   = "gke-lab-nodes"
  display_name = "GKE Lab Node Service Account"
  depends_on   = [google_project_service.apis]
}
resource "google_project_iam_member" "node_permissions" {
  project = var.project_id
  role    = "roles/container.defaultNodeServiceAccount"
  member  = "serviceAccount:${google_service_account.gke_nodes.email}"
}

# Zonal Standard cluster; private nodes, restricted public API endpoint.
resource "google_container_cluster" "gke" {
  name                     = "gke-lab-cluster"
  location                 = var.zone
  network                  = google_compute_network.vpc.id
  subnetwork               = google_compute_subnetwork.subnet.id
  networking_mode          = "VPC_NATIVE"
  remove_default_node_pool = true
  initial_node_count       = 1
  deletion_protection      = false # Lab only; enable for production.
  datapath_provider        = "ADVANCED_DATAPATH"
  enable_shielded_nodes    = true

  ip_allocation_policy {
    cluster_secondary_range_name  = "gke-pods"
    services_secondary_range_name = "gke-services"
  }
  private_cluster_config {
    enable_private_nodes    = true
    enable_private_endpoint = false
    master_ipv4_cidr_block  = var.control_plane_cidr
  }
  master_authorized_networks_config {
    gcp_public_cidrs_access_enabled = false
    cidr_blocks {
      cidr_block   = var.admin_cidr
      display_name = "Trusted administrator"
    }
  }
  workload_identity_config {
    workload_pool = "${var.project_id}.svc.id.goog"
  }
  release_channel {
    channel = "REGULAR"
  }
  node_config {
    service_account = google_service_account.gke_nodes.email
    oauth_scopes    = ["https://www.googleapis.com/auth/cloud-platform"]
  }
  lifecycle {
    precondition {
      condition     = startswith(var.zone, "${var.region}-")
      error_message = "The cluster zone must belong to the subnet region."
    }
  }
  depends_on = [google_compute_router_nat.nat, google_project_iam_member.node_permissions]
}

# Independently managed worker pool with automatic repair and upgrades.
resource "google_container_node_pool" "workers" {
  name       = "gke-lab-workers"
  location   = var.zone
  cluster    = google_container_cluster.gke.name
  node_count = var.node_count
  node_config {
    machine_type    = var.machine_type
    disk_size_gb    = 30
    disk_type       = "pd-balanced"
    service_account = google_service_account.gke_nodes.email
    oauth_scopes    = ["https://www.googleapis.com/auth/cloud-platform"]
    workload_metadata_config {
      mode = "GKE_METADATA"
    }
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

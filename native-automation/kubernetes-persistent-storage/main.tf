terraform {
  required_version = ">= 1.7.0, < 2.0.0"
  required_providers {
    kubernetes = { source = "hashicorp/kubernetes", version = "2.38.0" }
  }
}
# Explicit trusted kubeconfig file and named context; never fall back to current context.
variable "connection" {
  type        = object({ kubeconfig_path = string, context = string })
  description = "Existing trusted kubeconfig file and exact context. Inspect auth plugins before use."
  validation {
    condition = try(
      length([for c in yamldecode(file(var.connection.kubeconfig_path)).contexts : c if c.name == var.connection.context]) == 1 &&
      length([for cl in yamldecode(file(var.connection.kubeconfig_path)).clusters : cl if cl.name == one([for c in yamldecode(file(var.connection.kubeconfig_path)).contexts : c if c.name == var.connection.context]).context.cluster && startswith(cl.cluster.server, "https://") && !try(cl.cluster["insecure-skip-tls-verify"], false)]) == 1,
      false
    )
    error_message = "Kubeconfig must exist, contain the exact context, use HTTPS and not disable TLS verification."
  }
}
provider "kubernetes" {
  config_path    = var.connection.kubeconfig_path
  config_context = var.connection.context
  insecure       = false
}
variable "namespace" {
  type    = string
  default = "atlas-demo"
  validation {
    condition     = can(regex("^[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?$", var.namespace)) && var.namespace != "default" && !startswith(var.namespace, "kube-")
    error_message = "Use a dedicated non-system namespace."
  }
}
variable "name" {
  type    = string
  default = "atlas-web"
  validation {
    condition     = can(regex("^[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?$", var.name))
    error_message = "Use a Kubernetes DNS label."
  }
}

variable "storage_class" {
  type        = string
  description = "Existing approved CSI StorageClass; review reclaim policy and topology."
  validation {
    condition     = length(trimspace(var.storage_class)) > 0
    error_message = "Select a StorageClass explicitly."
  }
}
variable "size_gib" {
  type    = number
  default = 10
  validation {
    condition     = var.size_gib >= 1 && var.size_gib <= 100 && floor(var.size_gib) == var.size_gib
    error_message = "Lab storage size must be 1-100 integer GiB."
  }
}
# WaitForFirstConsumer classes can remain Pending until a Pod uses the claim.
resource "kubernetes_persistent_volume_claim_v1" "data" {
  wait_until_bound = false
  metadata {
    name      = var.name
    namespace = var.namespace
    labels    = { managed-by = "atlas-lab" }
  }
  spec {
    storage_class_name = var.storage_class
    access_modes       = ["ReadWriteOnce"]
    volume_mode        = "Filesystem"
    resources {
      requests = { storage = "${var.size_gib}Gi" }
    }
  }
  lifecycle {
    prevent_destroy = true # Require deliberate reviewed code change before data-destroying replacement.
  }
}
output "claim_name" { value = kubernetes_persistent_volume_claim_v1.data.metadata[0].name }

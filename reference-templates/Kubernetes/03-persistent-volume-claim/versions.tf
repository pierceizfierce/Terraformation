# Independent reference template. No credentials or real identifiers.
terraform {
  required_version = ">= 1.7.0, < 2.0.0"
  required_providers {
    kubernetes = { source = "hashicorp/kubernetes", version = "2.38.0" }
  }
}
provider "kubernetes" {
  config_path    = var.kubeconfig_path
  config_context = var.kube_context
  insecure       = false
}

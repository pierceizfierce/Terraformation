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

variable "app_label" {
  type    = string
  default = "web"
  validation {
    condition     = can(regex("^[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?$", var.app_label))
    error_message = "Use a nonempty application label."
  }
}
variable "ports" {
  type    = object({ service = number, target = number })
  default = { service = 80, target = 8080 }
  validation {
    condition     = alltrue([for p in values(var.ports) : p >= 1 && p <= 65535 && floor(p) == p])
    error_message = "Ports must be integers 1-65535."
  }
}
variable "exposure" {
  type = object({
    type             = string
    platform         = optional(string, "generic")
    acknowledge      = optional(bool, false)
    approved_sources = optional(list(string), [])
  })
  default = { type = "ClusterIP" }
  validation {
    condition = (contains(["ClusterIP", "NodePort", "LoadBalancer"], var.exposure.type) &&
      (var.exposure.type == "ClusterIP" || var.exposure.acknowledge) &&
      (var.exposure.type != "LoadBalancer" || (contains(["aks", "gke"], var.exposure.platform) &&
    length(var.exposure.approved_sources) > 0 && alltrue([for cidr in var.exposure.approved_sources : can(cidrnetmask(cidr)) && !endswith(cidr, "/0") && try(cidrhost(cidr, 0) == split("/", cidr)[0], false)]))))
    error_message = "ClusterIP is default. NodePort requires approval. LoadBalancer requires AKS/GKE, approval and non-default IPv4 source CIDRs."
  }
}
locals {
  internal_annotations = (var.exposure.type != "LoadBalancer" ? tomap({}) : var.exposure.platform == "aks" ?
    tomap({ "service.beta.kubernetes.io/azure-load-balancer-internal" = "true" }) :
  tomap({ "networking.gke.io/load-balancer-type" = "Internal" }))
}
# Cloud load-balancer annotations request private exposure; verify actual controller and firewall behavior.
resource "kubernetes_service_v1" "web" {
  wait_for_load_balancer = false
  metadata {
    name        = var.name
    namespace   = var.namespace
    labels      = { managed-by = "atlas-lab" }
    annotations = local.internal_annotations
  }
  spec {
    type     = var.exposure.type
    selector = { app = var.app_label, managed-by = "atlas-lab" }
    port {
      name        = "http"
      protocol    = "TCP"
      port        = var.ports.service
      target_port = var.ports.target
    }
    load_balancer_source_ranges = var.exposure.type == "LoadBalancer" ? var.exposure.approved_sources : null
  }
}
output "service_name" { value = kubernetes_service_v1.web.metadata[0].name }

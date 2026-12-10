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
}
variable "client_label" {
  type    = string
  default = "client"
}
variable "target_port" {
  type    = number
  default = 8080
  validation {
    condition     = var.target_port >= 1 && var.target_port <= 65535 && floor(var.target_port) == var.target_port
    error_message = "Use a valid TCP port."
  }
}
variable "acknowledge_isolation" {
  type = bool
  validation {
    condition     = var.acknowledge_isolation
    error_message = "Review impact before applying ingress isolation."
  }
}
# Select only lab-owned workloads; permit same-namespace client label on one TCP port.
resource "kubernetes_network_policy_v1" "web" {
  metadata {
    name      = var.name
    namespace = var.namespace
    labels    = { managed-by = "atlas-lab" }
  }
  spec {
    pod_selector { match_labels = { app = var.app_label, managed-by = "atlas-lab" } }
    policy_types = ["Ingress"]
    ingress {
      from {
        pod_selector { match_labels = { app = var.client_label } }
      }
      ports {
        protocol = "TCP"
        port     = tostring(var.target_port)
      }
    }
  }
}
output "policy_name" { value = kubernetes_network_policy_v1.web.metadata[0].name }

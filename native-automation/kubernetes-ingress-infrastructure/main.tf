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

variable "ingress_class" {
  type        = string
  description = "Existing reviewed ingress controller/class."
  validation {
    condition     = length(trimspace(var.ingress_class)) > 0
    error_message = "Explicit ingress class required."
  }
}
variable "hostname" {
  type    = string
  default = "web.example.com"
  validation {
    condition     = can(regex("^[a-z0-9-]+([.][a-z0-9-]+)+$", var.hostname))
    error_message = "Use a lowercase exact hostname."
  }
}
variable "tls_secret_name" {
  type        = string
  description = "Existing namespace-local TLS Secret name; no certificate contents are read."
  validation {
    condition     = can(regex("^[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?$", var.tls_secret_name))
    error_message = "TLS Secret name must be a DNS label."
  }
}
variable "backend_service" {
  type    = string
  default = "atlas-web"
}
variable "backend_port" {
  type    = number
  default = 80
  validation {
    condition     = var.backend_port >= 1 && var.backend_port <= 65535 && floor(var.backend_port) == var.backend_port
    error_message = "Supply a valid TCP port."
  }
}
variable "acknowledge_controller_exposure" {
  type = bool
  validation {
    condition     = var.acknowledge_controller_exposure
    error_message = "Explicitly review the selected controller's exposure before creating Ingress."
  }
}
# TLS certificate referenced by name; endpoint and enforcement are controller-specific.
resource "kubernetes_ingress_v1" "web" {
  wait_for_load_balancer = false
  metadata {
    name      = var.name
    namespace = var.namespace
    labels    = { managed-by = "atlas-lab" }
  }
  spec {
    ingress_class_name = var.ingress_class
    tls {
      hosts       = [var.hostname]
      secret_name = var.tls_secret_name
    }
    rule {
      host = var.hostname
      http {
        path {
          path      = "/"
          path_type = "Prefix"
          backend {
            service {
              name = var.backend_service
              port { number = var.backend_port }
            }
          }
        }
      }
    }
  }
}
output "ingress_name" { value = kubernetes_ingress_v1.web.metadata[0].name }

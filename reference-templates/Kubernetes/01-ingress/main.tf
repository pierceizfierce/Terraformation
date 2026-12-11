# Existing private ingress controller/class, namespace, service and namespace TLS secret required. Class name alone does not guarantee private exposure; TLS configuration terminates at controller, backend encryption is controller-specific. Verify exposure, DNS and certificate before use.
resource "kubernetes_ingress_v1" "example" {
  count                  = var.enable_lab ? 1 : 0
  wait_for_load_balancer = false
  metadata {
    name      = var.name
    namespace = var.namespace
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
              port { number = var.port }
            }
          }
        }
      }
    }
  }
}

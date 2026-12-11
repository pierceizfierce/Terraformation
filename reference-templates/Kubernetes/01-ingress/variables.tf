# Disabled by default to prevent accidental resource creation.
variable "enable_lab" {
  description = "Enable an approved isolated lab plan; not deployment approval."
  type        = bool
  default     = false
}

# Kubeconfig path. Replace mock values only in an approved lab.
variable "kubeconfig_path" {
  description = "Kubeconfig path."
  type        = string
  default     = "/home/atlas/.kube/lab-config"
}

# Kube context. Replace mock values only in an approved lab.
variable "kube_context" {
  description = "Kube context."
  type        = string
  default     = "atlas-lab"
}

# Resource name within your approved naming standard. Replace mock values only in an approved lab.
variable "name" {
  description = "Resource name within your approved naming standard."
  type        = string
  default     = "atlas-app-ingress"
}

# Namespace. Replace mock values only in an approved lab.
variable "namespace" {
  description = "Namespace."
  type        = string
  default     = "atlas-lab"
  validation {
    condition     = can(regex("^[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?$", var.namespace)) && var.namespace != "default" && !startswith(var.namespace, "kube-")
    error_message = "Use a dedicated non-system namespace."
  }
}

# Ingress class. Replace mock values only in an approved lab.
variable "ingress_class" {
  description = "Ingress class."
  type        = string
  default     = "internal-nginx"
}

# Hostname. Replace mock values only in an approved lab.
variable "hostname" {
  description = "Hostname."
  type        = string
  default     = "app.lab.example"
}

# Tls secret name. Replace mock values only in an approved lab.
variable "tls_secret_name" {
  description = "Tls secret name."
  type        = string
  default     = "atlas-tls"
}

# Backend service. Replace mock values only in an approved lab.
variable "backend_service" {
  description = "Backend service."
  type        = string
  default     = "atlas-app"
}

# Approved TCP port 1-65535. Replace mock values only in an approved lab.
variable "port" {
  description = "Approved TCP port 1-65535."
  type        = number
  default     = 443
  validation {
    condition     = var.port >= 1 && var.port <= 65535 && floor(var.port) == var.port
    error_message = "Choose an integer TCP port from 1 to 65535."
  }
}

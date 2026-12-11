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
  default     = "atlas-data"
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

# Storage class. Replace mock values only in an approved lab.
variable "storage_class" {
  description = "Storage class."
  type        = string
  default     = "atlas-encrypted-rwo"
}

# Size. Replace mock values only in an approved lab.
variable "size" {
  description = "Size."
  type        = string
  default     = "10Gi"
}

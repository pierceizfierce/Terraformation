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
  default     = "atlas-app-hpa"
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

# Deployment. Replace mock values only in an approved lab.
variable "deployment" {
  description = "Deployment."
  type        = string
  default     = "atlas-app"
}

# Min replicas. Replace mock values only in an approved lab.
variable "min_replicas" {
  description = "Min replicas."
  type        = number
  default     = 2
  validation {
    condition     = var.min_replicas >= 1 && var.min_replicas <= 10 && floor(var.min_replicas) == var.min_replicas
    error_message = "Choose an integer within the approved lab range."
  }
}

# Max replicas. Replace mock values only in an approved lab.
variable "max_replicas" {
  description = "Max replicas."
  type        = number
  default     = 5
  validation {
    condition     = var.max_replicas >= 1 && var.max_replicas <= 20 && floor(var.max_replicas) == var.max_replicas
    error_message = "Choose an integer within the approved lab range."
  }
}

# Target cpu. Replace mock values only in an approved lab.
variable "target_cpu" {
  description = "Target cpu."
  type        = number
  default     = 70
  validation {
    condition     = var.target_cpu >= 1 && var.target_cpu <= 100 && floor(var.target_cpu) == var.target_cpu
    error_message = "Choose an integer within the approved lab range."
  }
}

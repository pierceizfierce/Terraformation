# Disabled by default to prevent accidental resource creation.
variable "enable_lab" {
  description = "Enable an approved isolated lab plan; not deployment approval."
  type        = bool
  default     = false
}

# Explicit Azure subscription UUID. Replace mock values only in an approved lab.
variable "subscription_id" {
  description = "Explicit Azure subscription UUID."
  type        = string
  default     = "00000000-0000-0000-0000-000000000001"
}

# Resource name within your approved naming standard. Replace mock values only in an approved lab.
variable "name" {
  description = "Resource name within your approved naming standard."
  type        = string
  default     = "apps"
}

# Cluster id. Replace mock values only in an approved lab.
variable "cluster_id" {
  description = "Cluster id."
  type        = string
  default     = "/subscriptions/00000000-0000-0000-0000-000000000001/resourceGroups/atlas-lab-rg/providers/Microsoft.ContainerService/managedClusters/atlas-aks"
}

# Subnet id. Replace mock values only in an approved lab.
variable "subnet_id" {
  description = "Subnet id."
  type        = string
  default     = "/subscriptions/00000000-0000-0000-0000-000000000001/resourceGroups/atlas-lab-rg/providers/Microsoft.Network/virtualNetworks/atlas-hub/subnets/aks-nodes"
}

# Vm size. Replace mock values only in an approved lab.
variable "vm_size" {
  description = "Vm size."
  type        = string
  default     = "Standard_D4s_v5"
}

# Node count. Replace mock values only in an approved lab.
variable "node_count" {
  description = "Node count."
  type        = number
  default     = 2
  validation {
    condition     = var.node_count >= 1 && var.node_count <= 4 && floor(var.node_count) == var.node_count
    error_message = "Choose one to four nodes for the reference lab."
  }
}

variable "tags" {
  description = "Non-sensitive ownership and environment labels."
  type        = map(string)
  default     = { Environment = "lab", ManagedBy = "terraform" }
}

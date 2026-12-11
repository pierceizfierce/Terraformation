# Disabled by default to prevent accidental resource creation.
variable "enable_lab" {
  description = "Enable an approved isolated lab plan; not deployment approval."
  type        = bool
  default     = false
}

# Vsphere server. Replace mock values only in an approved lab.
variable "vsphere_server" {
  description = "Vsphere server."
  type        = string
  default     = "vcenter.lab.example"
}

# Resource name within your approved naming standard. Replace mock values only in an approved lab.
variable "name" {
  description = "Resource name within your approved naming standard."
  type        = string
  default     = "atlas-lab-vm"
}

# Resource pool id. Replace mock values only in an approved lab.
variable "resource_pool_id" {
  description = "Resource pool id."
  type        = string
  default     = "resgroup-101"
}

# Datastore id. Replace mock values only in an approved lab.
variable "datastore_id" {
  description = "Datastore id."
  type        = string
  default     = "datastore-201"
}

# Network id. Replace mock values only in an approved lab.
variable "network_id" {
  description = "Network id."
  type        = string
  default     = "dvportgroup-301"
}

# Template uuid. Replace mock values only in an approved lab.
variable "template_uuid" {
  description = "Template uuid."
  type        = string
  default     = "11111111-2222-4333-8444-555555555555"
}

# Guest id. Replace mock values only in an approved lab.
variable "guest_id" {
  description = "Guest id."
  type        = string
  default     = "ubuntu64Guest"
}

# Num cpus. Replace mock values only in an approved lab.
variable "num_cpus" {
  description = "Num cpus."
  type        = number
  default     = 2
  validation {
    condition     = var.num_cpus >= 1 && var.num_cpus <= 8 && floor(var.num_cpus) == var.num_cpus
    error_message = "Choose an integer within the approved lab range."
  }
}

# Memory mb. Replace mock values only in an approved lab.
variable "memory_mb" {
  description = "Memory mb."
  type        = number
  default     = 4096
  validation {
    condition     = var.memory_mb >= 1024 && var.memory_mb <= 16384 && floor(var.memory_mb) == var.memory_mb
    error_message = "Choose an integer within the approved lab range."
  }
}

# Provide these through approved secret injection (TF_VAR_*, never tfvars).
variable "vsphere_user" {
  type      = string
  sensitive = true
}
variable "vsphere_password" {
  type      = string
  sensitive = true
}

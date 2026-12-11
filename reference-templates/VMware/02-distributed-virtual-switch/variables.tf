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
  default     = "atlas-isolated-vds"
}

# Datacenter id. Replace mock values only in an approved lab.
variable "datacenter_id" {
  description = "Datacenter id."
  type        = string
  default     = "datacenter-101"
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

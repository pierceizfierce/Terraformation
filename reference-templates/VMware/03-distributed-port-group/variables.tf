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
  default     = "atlas-lab-portgroup"
}

# Dvs uuid. Replace mock values only in an approved lab.
variable "dvs_uuid" {
  description = "Dvs uuid."
  type        = string
  default     = "11111111-2222-4333-8444-555555555555"
}

# Vlan id. Replace mock values only in an approved lab.
variable "vlan_id" {
  description = "Vlan id."
  type        = number
  default     = 120
}

# Port count. Replace mock values only in an approved lab.
variable "port_count" {
  description = "Port count."
  type        = number
  default     = 8
}

# Approved external secret injection only.
variable "vsphere_user" {
  type      = string
  sensitive = true
}
variable "vsphere_password" {
  type      = string
  sensitive = true
}

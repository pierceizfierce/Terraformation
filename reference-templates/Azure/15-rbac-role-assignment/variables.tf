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

# Scope id. Replace mock values only in an approved lab.
variable "scope_id" {
  description = "Scope id."
  type        = string
  default     = "/subscriptions/00000000-0000-0000-0000-000000000001/resourceGroups/atlas-lab-rg"
}

# Principal id. Replace mock values only in an approved lab.
variable "principal_id" {
  description = "Principal id."
  type        = string
  default     = "11111111-2222-4333-8444-555555555555"
}

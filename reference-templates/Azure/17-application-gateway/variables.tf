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
  default     = "atlas-private-appgw"
}

# Existing Azure resource group. Replace mock values only in an approved lab.
variable "resource_group" {
  description = "Existing Azure resource group."
  type        = string
  default     = "atlas-lab-rg"
}

# Azure location. Replace mock values only in an approved lab.
variable "location" {
  description = "Azure location."
  type        = string
  default     = "eastus2"
}

# Subnet id. Replace mock values only in an approved lab.
variable "subnet_id" {
  description = "Subnet id."
  type        = string
  default     = "/subscriptions/00000000-0000-0000-0000-000000000001/resourceGroups/atlas-lab-rg/providers/Microsoft.Network/virtualNetworks/atlas-hub/subnets/appgw"
}

# Frontend ip. Replace mock values only in an approved lab.
variable "frontend_ip" {
  description = "Frontend ip."
  type        = string
  default     = "10.20.2.10"
}

# Identity id. Replace mock values only in an approved lab.
variable "identity_id" {
  description = "Identity id."
  type        = string
  default     = "/subscriptions/00000000-0000-0000-0000-000000000001/resourceGroups/atlas-lab-rg/providers/Microsoft.ManagedIdentity/userAssignedIdentities/atlas-appgw"
}

# Policy id. Replace mock values only in an approved lab.
variable "policy_id" {
  description = "Policy id."
  type        = string
  default     = "/subscriptions/00000000-0000-0000-0000-000000000001/resourceGroups/atlas-lab-rg/providers/Microsoft.Network/applicationGatewayWebApplicationFirewallPolicies/atlas-waf"
}

# Certificate secret id. Replace mock values only in an approved lab.
variable "certificate_secret_id" {
  description = "Certificate secret id."
  type        = string
  default     = "https://atlasdemo-vault.vault.azure.net/secrets/frontend-cert/"
}

# Frontend hostname. Replace mock values only in an approved lab.
variable "frontend_hostname" {
  description = "Frontend hostname."
  type        = string
  default     = "app.lab.example"
}

# Backend fqdn. Replace mock values only in an approved lab.
variable "backend_fqdn" {
  description = "Backend fqdn."
  type        = string
  default     = "backend.lab.example"
}

variable "tags" {
  description = "Non-sensitive ownership and environment labels."
  type        = map(string)
  default     = { Environment = "lab", ManagedBy = "terraform" }
}

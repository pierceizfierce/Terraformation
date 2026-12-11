# Disabled by default to prevent accidental resource creation.
variable "enable_lab" {
  description = "Enable an approved isolated lab plan; not deployment approval."
  type        = bool
  default     = false
}

# Explicit GCP project ID. Replace mock values only in an approved lab.
variable "project_id" {
  description = "Explicit GCP project ID."
  type        = string
  default     = "atlas-demo-project"
}

# Resource name within your approved naming standard. Replace mock values only in an approved lab.
variable "name" {
  description = "Resource name within your approved naming standard."
  type        = string
  default     = "atlas-vpc-flow"
}

# Existing approved Cloud VPN tunnel resource ID. Replace mock values only in an approved lab.
variable "vpn_tunnel" {
  description = "Existing approved Cloud VPN tunnel resource ID."
  type        = string
  default     = "projects/111122223333/regions/us-central1/vpnTunnels/atlas-hybrid-tunnel"
}

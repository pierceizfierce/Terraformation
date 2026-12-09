variable "nsx_manager" {
  description = "Fictional manager FQDN; override only for an authorized lab."
  type        = string
  default     = "nsx-manager.lab.example"
}

variable "ca_file" {
  description = "Optional trusted CA PEM path. Null uses provider/system trust."
  type        = string
  default     = null
}

variable "lab_name" {
  description = "Unique prefix for all lab objects."
  type        = string
  default     = "atlas-lab"
  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,30}$", var.lab_name))
    error_message = "Use a short lowercase lab name."
  }
}

variable "overlay_transport_zone_path" {
  description = "Mock existing overlay transport zone Policy API path."
  type        = string
  default     = "/infra/sites/default/enforcement-points/default/transport-zones/atlas-overlay-tz"
}

variable "tier0_gateway_path" {
  description = "Mock existing Tier-0 path; unused unless uplink enabled."
  type        = string
  default     = "/infra/tier-0s/atlas-lab-t0"
}

variable "enable_tier0_uplink" {
  description = "Opt-in only: connect the new T1 to an existing approved T0."
  type        = bool
  default     = false
}

variable "approve_lab_plan" {
  description = "Safety acknowledgement for an authorized isolated lab; default blocks plans with resources."
  type        = bool
  default     = false
}

variable "tier_networks" {
  description = "Mock workload networks. Unique canonical 10/8 /24 prefixes; .1 is gateway."
  type = object({
    web = string
    app = string
    db  = string
  })
  default = {
    web = "10.70.10.0/24"
    app = "10.70.20.0/24"
    db  = "10.70.30.0/24"
  }
  validation {
    condition = alltrue([
      for cidr in values(var.tier_networks) :
      can(cidrhost(cidr, 1)) && can(regex("^10\\.[0-9]+\\.[0-9]+\\.0/24$", cidr))
    ]) && length(distinct(values(var.tier_networks))) == 3
    error_message = "Use three distinct canonical private 10.x.x.0/24 networks."
  }
}

variable "client_cidr" {
  description = "Mock approved hybrid client subnet (requires external routing if uplink enabled)."
  type        = string
  default     = "10.80.10.0/24"
  validation {
    condition     = can(cidrhost(var.client_cidr, 1)) && can(regex("^10\\.[0-9]+\\.[0-9]+\\.0/24$", var.client_cidr))
    error_message = "Use a canonical private 10.x.x.0/24 client network."
  }
}

variable "admin_cidr" {
  description = "Mock approved jump host, a single IPv4 /32."
  type        = string
  default     = "10.80.20.10/32"
  validation {
    condition     = can(cidrhost(var.admin_cidr, 0)) && can(regex("^10\\.[0-9]+\\.[0-9]+\\.[0-9]+/32$", var.admin_cidr))
    error_message = "Use a private 10.x.x.x/32 jump host."
  }
}

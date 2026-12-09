variable "networks" {
  type = map(string)
  default = {
    prod   = "10.10.0.0/16"
    dev    = "10.20.0.0/16"
    shared = "10.30.0.0/16"
  }
  validation {
    condition     = try(length(var.networks) == 3 && alltrue([for n in ["prod", "dev", "shared"] : contains(keys(var.networks), n)]) && alltrue([for c in values(var.networks) : can(cidrhost(c, 0)) && can(regex("^10\\.[0-9]+\\.0\\.0/16$", c))]) && length(distinct(values(var.networks))) == 3, false)
    error_message = "Use distinct canonical 10.x.0.0/16 ranges for prod, dev and shared."
  }
}
locals {
  # Separate attachment and workload subnets in each of two AZs.
  subnets = {
    for item in flatten([for name, cidr in var.networks : [
      for az in range(2) : [
        { key = "${name}-attach-${az}", vpc = name, az = az, kind = "attach", cidr = cidrsubnet(cidr, 8, az) },
        { key = "${name}-workload-${az}", vpc = name, az = az, kind = "workload", cidr = cidrsubnet(cidr, 8, az + 10) }
      ]
    ]]) : item.key => item
  }
  # Both directions must exist. Prod/dev have no route to each other.
  pairs = { prod = ["shared"], dev = ["shared"], shared = ["prod", "dev"] }
  routes = {
    for pair in flatten([for src, destinations in local.pairs : [for dst in destinations :
      { key = "${src}-${dst}", from = src, to = dst, destination = var.networks[dst] }
    ]]) : pair.key => pair
  }
}
output "networks" {
  value = var.networks
}
output "subnets" {
  value = local.subnets
}
output "routes" {
  value = local.routes
}

variable "vnet_cidr" {
  type    = string
  default = "10.40.0.0/16"
  validation {
    condition     = can(cidrhost(var.vnet_cidr, 0)) && can(regex("^10\\.[0-9]+\\.0\\.0/16$", var.vnet_cidr))
    error_message = "Select a canonical private 10.x.0.0/16 lab network."
  }
}
variable "storage_name" {
  type    = string
  default = "atlasnetlab20261209"
  validation {
    condition     = can(regex("^[a-z0-9]{3,24}$", var.storage_name))
    error_message = "Storage accounts require 3-24 lowercase letters/numbers."
  }
}
# Derive subnets and the standard Azure service FQDN from named variables.
output "plan" {
  value = {
    vnet                  = var.vnet_cidr
    workload              = cidrsubnet(var.vnet_cidr, 8, 1)
    private_endpoint      = cidrsubnet(var.vnet_cidr, 8, 2)
    mock_endpoint_ip      = cidrhost(cidrsubnet(var.vnet_cidr, 8, 2), 10)
    storage_name          = var.storage_name
    fqdn                  = "${var.storage_name}.blob.core.windows.net"
    dns_zone              = "privatelink.blob.core.windows.net"
    public_network_access = false
    shared_key            = false
    allowed_port          = 443
  }
}

# Independent reference template. No credentials or real identifiers.
terraform {
  required_version = ">= 1.7.0, < 2.0.0"
  required_providers {
    vsphere = { source = "vmware/vsphere", version = "2.14.2" }
  }
}
provider "vsphere" {
  user                 = var.vsphere_user
  password             = var.vsphere_password
  vsphere_server       = var.vsphere_server
  allow_unverified_ssl = false
}

terraform {
  required_version = ">= 1.12.2, < 2.0.0"

  required_providers {
    nsxt = {
      source  = "vmware/nsxt"
      version = "3.12.1"
    }
  }
}

# The provider calls the NSX Policy REST API. Use an approved, restricted
# identity via NSXT_USERNAME/NSXT_PASSWORD or approved certificate auth.
# No password is stored in Terraform variables or source code.
provider "nsxt" {
  host                 = var.nsx_manager
  allow_unverified_ssl = false
  ca_file              = var.ca_file
}


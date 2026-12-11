mock_provider "azurerm" {}
variables {
  subscription_id     = "11111111-2222-4333-8444-555555555555"
  resource_group_name = "atlas-example-rg"
  location            = "eastus2"
  subnet_id           = "/subscriptions/11111111-2222-4333-8444-555555555555/resourceGroups/atlas-example-rg/providers/Microsoft.Network/virtualNetworks/atlas-vnet/subnets/workload"
  ssh_public_key      = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAABAgMEBQYHCAkKCwwNDg8QERITFBUWFxgZGhscHR4f mock-only"
}
run "private_ssh_only" {
  command = plan
  assert {
    condition     = azurerm_linux_virtual_machine.vm.disable_password_authentication && azurerm_linux_virtual_machine.vm.secure_boot_enabled
    error_message = "Password auth must be disabled and secure boot enabled."
  }
}
run "reject_any_source_ssh" {
  command = plan
  variables { management_cidr = "0.0.0.0/0" }
  expect_failures = [var.management_cidr]
}

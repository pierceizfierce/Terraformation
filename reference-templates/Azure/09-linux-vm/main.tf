# Requires pre-created private NIC with approved NSG; confirm no public IP. Synthetic SSH public key must be replaced, never supply private key. Pin image version for production.
resource "azurerm_linux_virtual_machine" "example" {
  count                           = var.enable_lab ? 1 : 0
  name                            = var.name
  location                        = var.location
  resource_group_name             = var.resource_group
  size                            = var.size
  admin_username                  = var.admin_username
  disable_password_authentication = true
  network_interface_ids           = [var.nic_id]
  admin_ssh_key {
    username   = var.admin_username
    public_key = var.ssh_public_key
  }
  identity { type = "SystemAssigned" }
  secure_boot_enabled = true
  vtpm_enabled        = true
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "StandardSSD_LRS"
  }
  source_image_reference {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }
  tags = var.tags
}

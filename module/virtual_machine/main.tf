data "azurerm_network_interface" "datanic" {
  for_each            = var.vm
  name                = each.value.nic_name
  resource_group_name = each.value.rg_name
}
resource "azurerm_linux_virtual_machine" "vmdev" {
  for_each                        = var.vm
  name                            = each.value.vm_name
  resource_group_name             = each.value.rg_name
  location                        = each.value.location
  size                            = each.value.size
  admin_username                  = each.value.username
  admin_password                  = each.value.password
  network_interface_ids           = [data.azurerm_network_interface.datanic[each.key].id]
  disable_password_authentication = false

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}
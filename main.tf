resource "azurerm_resource_group" "dev_rg_10a" {
  for_each = var.rg
  name = each.value.name
  location = each.value.location
}
resource "azurerm_virtual_network" "dev_vnet_10a" {
  for_each = var.vnet
  name                = each.value.name
  address_space       = each.value.address_space
  location            = each.value.location
  resource_group_name = azurerm_resource_group.dev_rg_10a[each.value.rgkey].name
}

resource "azurerm_subnet" "dev_subnet_10a" {
  for_each = var.subnet
  name                 = each.value.name
  resource_group_name  = azurerm_resource_group.dev_rg_10a[each.value.rgkey].name
  virtual_network_name = azurerm_virtual_network.dev_vnet_10a[each.value.vnetkey].name
  address_prefixes     = each.value.address_prefixes
}

resource "azurerm_network_interface" "dev_nic_10a" {
  for_each = var.nic
  name                = each.value.name
  location            = each.value.location
  resource_group_name = azurerm_resource_group.dev_rg_10a[each.value.rgkey].name

  ip_configuration {
    name                          = each.value.ip_name
    subnet_id                     = azurerm_subnet.dev_subnet_10a[each.value.subnetkey].id
    private_ip_address_allocation = each.value.private_ip_address_allocation
  }
}

resource "azurerm_virtual_machine" "dev_vm_10a" {
  for_each = var.vm
  name                  = each.value.name
  location              = each.value.location
  resource_group_name   = azurerm_resource_group.dev_rg_10a[each.value.rgkey].name
  network_interface_ids = [azurerm_network_interface.dev_nic_10a[each.value.nickey].id]
  vm_size               = each.value.vm_size
# public_ip_address_id = azurerm_public_ip.dev_publicip_10a[each.value.ipkey].id
# If I want to pass public ip on vm then. 
# If you are doing in module format and you want to pass public ip in vm then first run public ip module and put the id in vm module and run vm. 

  storage_image_reference {
    publisher = each.value.publisher
    offer     = each.value.offer
    sku       = each.value.sku
    version   = each.value.version
  }
  storage_os_disk {
    name              = each.value.diskname
    caching           = each.value.caching
    create_option     = each.value.create_option
    managed_disk_type = each.value.managed_disk_type
  }
  os_profile {
    computer_name  = each.value.computer_name
    admin_username = each.value.admin_username
    admin_password = each.value.admin_password
  }
  os_profile_linux_config {
    disable_password_authentication = false
  }
#   If you want to create a windows machine then need to add other module where this linux config block will show like the below
# os_profile_windows_config {
    # disable_password_authentication = false //Make this line commented
#   }
}
resource "azurerm_virtual_network_peering" "dev_networkpeering_10a" {
  for_each = var.networkpeering
  name                      = each.value.name
  resource_group_name       = azurerm_resource_group.dev_rg_10a[each.value.rgkey].name
  virtual_network_name      = azurerm_virtual_network.dev_vnet_10a[each.value.vnetkey].name
  remote_virtual_network_id = azurerm_virtual_network.dev_vnet_10a[each.value.remotevnetkey].id
}
# peering should always need two sided, so first map contains first vnet name (vnet1 name) and remote vnet (vnet2 id)
# And second map contains second vnet name (vnet2 name) and remote vnet (vnet1 id)
resource "azurerm_network_security_group" "dev_nsg_10a" {
    for_each = var.nsg
  name                = each.value.name
  location            = each.value.location
  resource_group_name = azurerm_resource_group.dev_rg_10a[each.value.rgkey].name

  security_rule {
    name                       = each.value.rulename
    priority                   = each.value.priority
    direction                  = each.value.direction
    access                     = each.value.access
    protocol                   = each.value.protocol
    source_port_range          = each.value.source_port_range
    destination_port_range     = each.value.destination_port_range
    source_address_prefix      = each.value.source_address_prefix
    destination_address_prefix = each.value.destination_address_prefix  
  }

}
resource "azurerm_subnet_network_security_group_association" "example" {
  for_each = var.nicnsg_association
  subnet_id                 = azurerm_subnet.dev_subnet_10a[each.key].id
  network_security_group_id = azurerm_network_security_group.dev_nsg_10a[each.value].id
}
resource "azurerm_public_ip" "dev_publicip_10a" {
  for_each = var.publicip
  name                = each.value.name
  location            = each.value.location
  resource_group_name = azurerm_resource_group.dev_rg_10a[each.value.rgkey].name
  allocation_method   = each.value.allocation_method
  sku                 = each.value.sku
}

resource "azurerm_bastion_host" "dev_bastion_10a" {
  for_each = var.bastion
  name                = each.value.name
  location            = each.value.location
  resource_group_name = azurerm_resource_group.dev_rg_10a[each.value.rgkey].name

  ip_configuration {
    name                 = each.value.ipbastionname 
    subnet_id            = azurerm_subnet.dev_subnet_10a[each.value.subnetkey].id
    public_ip_address_id = azurerm_public_ip.dev_publicip_10a[each.value.ipkey].id
  }
}
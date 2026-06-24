rg ={
  rg1 = {
  name = "dev_rg_10a"
  location = "west europe"
  }
}
vnet ={
    vnet1 = {
        name = "devvnet10a"
        address_space       = ["10.0.0.0/16"]
        location            = "westeurope"
        rgkey = "rg1"
    }
      vnet2 = {
        name = "devvnet11a"
        address_space       = ["192.168.0.0/16"]
        location            = "westeurope"
        rgkey = "rg1"
    }
  
}

subnet = {
 subnet1 ={
        name                = "devsubnet10a"
        rgkey               = "rg1"
        vnetkey             = "vnet1"
        address_prefixes    = ["10.0.1.0/24"]
 }
 subnet2 ={
        name                = "devsubnet11a"
        rgkey               = "rg1"
        vnetkey             = "vnet1"
        address_prefixes    = ["10.0.2.0/24"]
 }
 subnet3 ={
        name                = "devsubnet12a"
        rgkey               = "rg1"
        vnetkey             = "vnet2"
        address_prefixes    = ["192.168.1.0/24"]
 }
 subnet4 ={
        name                = "AzureBastionSubnet"
        rgkey               = "rg1"
        vnetkey             = "vnet1"
        address_prefixes    = ["10.0.10.0/26"]
 }
}
nic = {

nic1 = {
  name                = "devnic10a"
  location            = "westeurope"
  rgkey               = "rg1"

  
    ip_name                       = "nic1config"
    subnetkey                     = "subnet1"
    private_ip_address_allocation = "Dynamic"
  }
nic2 = {
  name                = "devnic11a"
  location            = "westeurope"
  rgkey               = "rg1"

  
    ip_name                       = "nic2config"
    subnetkey                     = "subnet2"
    private_ip_address_allocation = "Dynamic"
  }
nic3 = {
  name                = "devnic12a"
  location            = "westeurope"
  rgkey               = "rg1"

  
    ip_name                       = "nic3config"
    subnetkey                     = "subnet3"
    private_ip_address_allocation = "Dynamic"
  }
}

vm = {
 vm1 = {
  name                  = "devvm10a"
  location              = "westeurope"
  rgkey                 = "rg1"
  nickey                = "nic1"
  vm_size               = "Standard_D2ads_v7"

#   storage_image_reference {
  publisher = "Canonical"
offer     = "ubuntu-24_04-lts"
sku       = "server"
version   = "latest"
  
#   storage_os_disk {
    diskname          = "myosdisk1"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  
#   os_profile {
    computer_name  = "devhost"
    admin_username = "devadmin"
    admin_password = "Password1234!"
}
vm2 = {

  name                  = "devvm11a"
  location              = "westeurope"
  rgkey                 = "rg1"
  nickey                = "nic3"
  vm_size               = "Standard_D2ads_v7"

#   storage_image_reference {
    publisher = "Canonical"
offer     = "ubuntu-24_04-lts"
sku       = "server"
version   = "latest"
  
#   storage_os_disk {
    diskname          = "myosdisk2"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  
#   os_profile {
    computer_name  = "devhost"
    admin_username = "devadmin"
    admin_password = "Password1234!"

  
}
  
}
networkpeering = {
  peering1 = {
    name                    = "peervnet1to2"
    rgkey                   = "rg1"
    vnetkey                 = "vnet1"
    remotevnetkey           = "vnet2"
  }
  peering2 = {
    name                    = "peervnet2to1"
    rgkey                   = "rg1"
    vnetkey                 = "vnet2"
    remotevnetkey           = "vnet1"
  }
}
nsg = {
  nsg1 ={
  name                = "devnsg10a"
  location            = "westeurope"
  rgkey               = "rg1"

#   security_rule {
    rulename                   = "1"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
  nsg2 ={
  name                = "devnsg11a"
  location            = "westeurope"
  rgkey               = "rg1"

#   security_rule {
    rulename                   = "1"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "3389"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

}
nicnsg_association={
    "subnet1" = "nsg1"

}
publicip = {
    publicip1 = {
    name                = "ip1"
    location            = "westeurope"
    rgkey               = "rg1"
    allocation_method   = "Static"
    sku                 = "Standard"
    }
}

bastion = {
 bastion1 ={ 
  name                = "devbastion"
  location            = "westeurope"
  rgkey               = "rg1"

#   ip_configuration {
    ipbastionname           = "ipconfigbastion"
    subnetkey               = "subnet4"
    ipkey                   = "publicip1"
  }
}
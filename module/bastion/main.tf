data "azurerm_subnet" "subnetbastion" {
  name                 = "AzureBastionSubnet"
  virtual_network_name = "emmyvnet"
  resource_group_name  = "emmyrg"
}

data "azurerm_public_ip" "pipbastion" {
  name                = "emmybastionpip"
  resource_group_name = "emmyrg"
}

resource "azurerm_bastion_host" "bastion" {
  for_each            = var.bastion
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                 = each.value.ip_name
    subnet_id            = data.azurerm_subnet.subnetbastion.id
    public_ip_address_id = data.azurerm_public_ip.pipbastion.id
  }
}
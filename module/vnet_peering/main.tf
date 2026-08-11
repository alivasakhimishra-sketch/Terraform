data "azurerm_virtual_network" "vnetpeering1" {
  for_each            = var.peering
  name                = each.value.vnet1_name
  resource_group_name = each.value.resource_group_name
}
data "azurerm_virtual_network" "vnetpeering2" {
  for_each            = var.peering
  name                = each.value.vnet2_name
  resource_group_name = each.value.resource_group_name
}
resource "azurerm_virtual_network_peering" "peering" {
  for_each                  = var.peering
  name                      = each.value.peering_name
  resource_group_name       = each.value.resource_group_name
  virtual_network_name      = data.azurerm_virtual_network.vnetpeering1[each.key].name
  remote_virtual_network_id = data.azurerm_virtual_network.vnetpeering2[each.key].id
}


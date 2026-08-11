module "resource_group" {
  source         = "../../module/resource_group"
  resource_group = var.resource_group
}
module "virtual_network" {
  depends_on      = [module.resource_group]
  source          = "../../module/virtual_network"
  virtual_network = var.virtual_network
}
module "subnet" {
  depends_on = [module.virtual_network]
  source     = "../../module/subnet"
  snet       = var.snet
}
module "public_ip" {
  depends_on = [module.resource_group]
  source     = "../../module/public_ip"
  pip        = var.pip
}
module "network_interface" {
  depends_on = [module.subnet, module.public_ip]
  source     = "../../module/network_interface"
  nic        = var.nic
}
module "virtual_machine" {
  depends_on = [module.network_interface]
  source     = "../../module/virtual_machine"
  vm         = var.vm
}
module "bastion" {
  depends_on = [module.resource_group, module.virtual_network, module.subnet]
  source     = "../../module/bastion"
  bastion    = var.bastion

}
module "peering" {
  depends_on = [module.virtual_network]
  source     = "../../module/vnet_peering"
  peering    = var.peering
}
module "application_gateway" {
  depends_on = [module.resource_group, module.subnet, module.public_ip]
  source     = "../../module/application_gateway"
  appgw      = var.appgw
}

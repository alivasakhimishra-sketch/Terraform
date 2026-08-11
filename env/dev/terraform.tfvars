resource_group = {
  rg1 = {
    name     = "emmyrg"
    location = "koreacentral"
  }
  rg2 = {
    name     = "emmyrg1"
    location = "koreacentral"
  }
}
virtual_network = {
  vnet1 = {
    name                = "emmyvnet"
    location            = "koreacentral"
    resource_group_name = "emmyrg"
    address_space       = ["10.0.0.0/16"]
  }
  vnet2 = {
    name                = "emmyvnet1"
    location            = "koreacentral"
    resource_group_name = "emmyrg"
    address_space       = ["10.1.0.0/16"]
  }
}
snet = {
  snet1 = {
    name                 = "emmysnet1"
    resource_group_name  = "emmyrg"
    virtual_network_name = "emmyvnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
  snet2 = {
    name                 = "emmysnet2"
    resource_group_name  = "emmyrg"
    virtual_network_name = "emmyvnet"
    address_prefixes     = ["10.0.2.0/24"]
  }
  snet3 = {
    name                 = "AzureBastionSubnet"
    resource_group_name  = "emmyrg"
    virtual_network_name = "emmyvnet"
    address_prefixes     = ["10.0.3.0/26"]
  }
}
pip = {
  pip1 = {
    name                = "emmypip1"
    resource_group_name = "emmyrg"
    location            = "koreacentral"
    allocation_method   = "Static"
  }
  pip2 = {
    name                = "emmypip2"
    resource_group_name = "emmyrg"
    location            = "koreacentral"
    allocation_method   = "Static"
  }
  pip3 = {
    name                = "emmybastionpip"
    resource_group_name = "emmyrg"
    location            = "koreacentral"
    allocation_method   = "Static"
  }
}
nic = {
  nic1 = {
    nic_name       = "emmynic1"
    location       = "koreacentral"
    rg_name        = "emmyrg"
    ip_config_name = "internal1"
    subnet_name    = "emmysnet1"
    vnet_name      = "emmyvnet"
    pip_name       = "emmypip1"
  }
  nic2 = {
    nic_name       = "emmynic2"
    location       = "koreacentral"
    rg_name        = "emmyrg"
    ip_config_name = "internal2"
    subnet_name    = "emmysnet2"
    vnet_name      = "emmyvnet"
    pip_name       = "emmypip2"
  }
}
vm = {
  vm1 = {
    vm_name  = "emmyvm1"
    rg_name  = "emmyrg"
    location = "koreacentral"
    size     = "Standard_D4_v5"
    username = "emmyuser"
    password = "emmyuser@123"
    nic_name = "emmynic1"
  }
  vm2 = {
    vm_name  = "emmyvm2"
    rg_name  = "emmyrg"
    location = "koreacentral"
    size     = "Standard_D4_v5"
    username = "emmyuser"
    password = "emmyuser@123"
    nic_name = "emmynic2"
  }

}
bastion = {
  bastion1 = {
    name                = "emmybastion"
    location            = "koreacentral"
    resource_group_name = "emmyrg"
    ip_name             = "bastion-ip-config"
  }
}
peering = {
  peering1 = {
    peering_name        = "vnet1_to_2"
    vnet1_name          = "emmyvnet"
    vnet2_name          = "emmyvnet1"
    resource_group_name = "emmyrg"


  }
  peering2 = {
    peering_name        = "vnet2_to_1"
    vnet1_name          = "emmyvnet"
    vnet2_name          = "emmyvnet1"
    resource_group_name = "emmyrg"

  }
}
appgw = {
  appgw1 = {
    name                          = "emmyappgw"
    location                      = "koreacentral"
    resource_group_name           = "emmyrg"
    sku_name                      = "Standard_Small"
    sku_tier                      = "Standard"
    capacity                      = 1
    gateway_ip_configuration_name = "appgw-ip-config"
    subnet_name                   = "emmysnet1"
    vnet_name                     = "emmyvnet"
    frontend_port_name            = "appgw-http-port"
    frontend_port                 = 80
    frontend_ip_config_name       = "appgw-frontend-ip"
    pip_name                      = "emmypip1"
    backend_address_pool_name     = "appgw-backend-pool"
    backend_http_settings_name    = "appgw-http-settings"
    http_listener_name            = "appgw-http-listener"
    request_routing_rule_name     = "appgw-routing-rule"
    priority                      = 10
    backend_port                  = 80
  }
}
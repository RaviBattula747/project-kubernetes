resource "azurerm_virtual_network" "vnet" {
  name                = var.vnetName
  address_space       = var.cidr
  location            = "southIndia"
  resource_group_name = var.resourceGroupName
}

resource "azurerm_subnet" "snet" {
  name                 = vr.subnet
  resource_group_name  = var.resourceGroupName
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = var.cidr
}

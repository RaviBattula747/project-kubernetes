resource "azurerm_virtual_network" "vnet" {
  name                = var.parameters.vnetName
  address_space       = var.parameters.cidr
  location            = "southIndia"
  resource_group_name = var.parameters.resourceGroupName
}

resource "azurerm_subnet" "snet" {
  name                 = var.parameters.subnetName
  resource_group_name  = var.parameters.resourceGroupName
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = var.parameters.cidr
}

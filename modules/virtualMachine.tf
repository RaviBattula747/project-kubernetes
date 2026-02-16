resource "azurerm_public_ip" "pip" {
  name                = "${var.parameters.virtualMachineName}-pip"
  resource_group_name = var.parameters.resourceGroupName
  location            = "south India"
  allocation_method   = "Static"
}

// resource "azurerm_public_ip" "pip-win" {
//   name                = "${var.parameters.virtualMachineName}-win-pip"
//   resource_group_name = var.parameters.resourceGroupName
//   location            = "south India"
//   allocation_method   = "Static"
// }

resource "azurerm_network_security_group" "dev-nsg" {
  name                = "${var.parameters.virtualMachineName}-nsg"
  location            = "south India"
  resource_group_name = var.parameters.resourceGroupName

  security_rule {
    name                       = "SSH"
    priority                   = 1001
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
    security_rule {
    name                       = "kubectl"
    priority                   = 1002
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "8080"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
    security_rule {
    name                       = "RDP"
    priority                   = 1003
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "3389"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

resource "azurerm_network_interface_security_group_association" "dev-nsg-association" {
  network_interface_id      = azurerm_network_interface.vm-nic.id
  network_security_group_id = azurerm_network_security_group.dev-nsg.id
}

// resource "azurerm_network_interface_security_group_association" "dev-nsg-association-win" {
//   network_interface_id      = azurerm_network_interface.vm-nic-win.id
//   network_security_group_id = azurerm_network_security_group.dev-nsg.id
// }

resource "azurerm_network_interface" "vm-nic" {
  name                = "${var.parameters.virtualMachineName}-nic"
  location            = "south India"
  resource_group_name = var.parameters.resourceGroupName

  ip_configuration {
    name                          = "${var.parameters.virtualMachineName}-ipconfig"
    subnet_id                     = azurerm_subnet.snet.id
    private_ip_address_allocation = "Static"
    private_ip_address            = var.parameters.ipaddress
    public_ip_address_id          = azurerm_public_ip.pip.id
  }
}

// resource "azurerm_network_interface" "vm-nic-win" {
//   name                = "${var.parameters.virtualMachineName}-nic-win"
//   location            = "south India"
//   resource_group_name = var.parameters.resourceGroupName

//   ip_configuration {
//     name                          = "${var.parameters.virtualMachineName}-win-ipconfig"
//     subnet_id                     = azurerm_subnet.snet.id
//     private_ip_address_allocation = "Dynamic"
//     public_ip_address_id          = azurerm_public_ip.pip-win.id
//   }
// }

output "id" {
  value = azurerm_linux_virtual_machine.example.id
}

resource "azurerm_linux_virtual_machine" "example" {
  name                = var.parameters.virtualMachineName
  resource_group_name = var.parameters.resourceGroupName
  location            = "south India"
  size                = var.parameters.size #"Standard_D4s_v2"
  disable_password_authentication = false
    admin_username   = "adminuser"
    admin_password = "EsterRani@0301"
  network_interface_ids = [
    azurerm_network_interface.vm-nic.id,
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

    source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }
}

// resource "azurerm_windows_virtual_machine" "main" {
//   name                  = "${var.parameters.virtualMachineName}-win"
//   admin_username        = "azureuser"
//   admin_password        = "EsterRani@0301"
//   location              = "South India"
//   resource_group_name   = var.parameters.resourceGroupName
//   network_interface_ids = [azurerm_network_interface.vm-nic-win.id]
//   size                  = var.parameters.size

//   os_disk {
//     name                 = "myOsDisk"
//     caching              = "ReadWrite"
//     storage_account_type = "Premium_LRS"
//   }

//   source_image_reference {
//     publisher = "MicrosoftWindowsServer"
//     offer     = "WindowsServer"
//     sku       = "2022-datacenter-azure-edition"
//     version   = "latest"
//   }
// }
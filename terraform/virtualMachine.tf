module "vm1" {
    source = "../modules/"
    parameters = local.parameters
}

locals {
parameters = {
    vnetName = "ravi-vnet"
    subnetName = "ravi-subnet"
    cidr = ["10.10.10.0/24"]
    virtualMachineName = "Ravi-VM"
    size = "Standard_D2s_v4"
    ipaddress = "10.10.10.5"
    resourceGroupName = "rg-dev-prj-01"
}
}

resource "azurerm_virtual_machine_extension" "kubernetesInstallation" {
  name                 = "kubectl-extension"
  virtual_machine_id   = module.vm1.id
  publisher            = "Microsoft.Compute"
  type                 = "CustomScriptExtension"
  type_handler_version = "1.10"

  settings = jsonencode({
    commandToExecute = "powershell -NoProfile -ExecutionPolicy Bypass -Command \"\
      winget install curl.curl --silent --accept-source-agreements --accept-package-agreements; \
      curl.exe -LO 'https://dl.k8s.io/release/v1.35.0/bin/windows/amd64/kubectl.exe' \
    \""
  })
}
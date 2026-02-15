module "vm1" {
    source = "../modules/"
    parameters = local.parameters
}
locals = {
"parameters" = {
    vnetName = "ravi-vnet"
    subnetName = "ravi-subnet"
    cidr = ["10.10.10.0/24"]
    virtualMachineName = "Ravi-VM"
    size = "Standard_D2s_v4"
    ipaddress = "10.10.10.5"
    resourceGroupName = "rg-dev-prj-01"
}
}
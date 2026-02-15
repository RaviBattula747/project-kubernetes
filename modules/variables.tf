variable "parameters" {
    type = object {(
    vnetName = string
    subnetName = string
    cidr = list(string)
    virtualMachineName = string
    size = string
    ipaddress = string
    resourceGroupName = string 
    )}
}
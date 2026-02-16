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

// resource "azurerm_virtual_machine_extension" "install_kubectl" {
//   name                 = "install-kubectl"
//   virtual_machine_id   = module.vm1.id
//   publisher            = "Microsoft.Azure.Extensions"
//   type                 = "CustomScript"
//   type_handler_version = "2.1"

//   settings = jsonencode({
//     commandToExecute = <<-CMD
//       bash -euxo pipefail -c '
//         # Ensure prerequisites
//         apt-get update -y
//         apt-get install -y curl ca-certificates

//         # Download latest stable kubectl for linux/amd64
//         cd /tmp
//         K8S_VER=$(curl -L -s https://dl.k8s.io/release/stable.txt)
//         curl -LO "https://dl.k8s.io/release/${K8S_VER}/bin/linux/amd64/kubectl"

//         # Install to /usr/local/bin with correct ownership and permissions
//         install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl

//         # Verify
//         kubectl version --client --output=yaml || true
//       '
//     CMD
//   })
//     depends_on = [module.vm1.id]
// }
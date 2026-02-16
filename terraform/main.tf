resource "azurerm_resource_group" "devRg"{
    name = "rg-dev-prj-01"
    location = "South India"
}

# https://kubernetes.io/docs/tasks/tools/install-kubectl-linux/
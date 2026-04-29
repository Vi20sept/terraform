provider "azurerm" {
    features{}
    subscription_id="830c5b72-f21c-438c-9865-56284ccb4bdd"
}

resource "azurerm_resource_group" "rg" {
    name="terrarg${terraform.workspace}"
    location="Central India"
}

module "vm" {
    source = "./modules01/vm"
    for_each = var.vms

    vm_name="${each.value.vm_name}${terraform.workspace}"
    vnet_name="${each.value.vnet_name}${terraform.workspace}"
    subnet_name="${each.value.subnet_name}${terraform.workspace}"
    address_space=each.value.address_space
    subnet_prefixes=each.value.subnet_prefixes
    resource_group=azurerm_resource_group.rg.name
    location=azurerm_resource_group.rg.location
}
provider "azurerm" {
    features{}
    subscription_id= "a3d75254-95de-48a5-99bb-e0d13deb9d94"
}

resource "azurerm_resource_group" "rg" {
    name="terrarg01"
    location="Central India"
}


module "acr" {

    source = "./modules/acr"

    for_each = var.acr

    acr_name= each.value.acr_name
    resource_group=azurerm_resource_group.rg.name
    location=azurerm_resource_group.rg.location
    
}

module "aks" {
    source = "./modules/aks"

    for_each = var.aks

    vm_size=each.value.vm_size
    aks_name= each.value.aks_name
    resource_group=azurerm_resource_group.rg.name
    location=azurerm_resource_group.rg.location
    acr_id=module.acr["acr"].acr_id

}

module "vm" {
    source = "./modules/vm"

    for_each = var.vms

    vm_name=each.value.vm_name
    vnet_name=each.value.vnet_name
    subnet_name=each.value.subnet_name
    address_space=each.value.address_space
    subnet_prefixes=each.value.subnet_prefixes
    resource_group=azurerm_resource_group.rg.name
    location=azurerm_resource_group.rg.location
}


provider "azurerm" {
    features{}
    subscription_id="a3d75254-95de-48a5-99bb-e0d13deb9d94"
}

resource "azurerm_resource_group" "rg" {
    name="terrarg${terraform.workspace}"
    location="Central India"
}

module "vm" {
    source = "./modules/vm"
    for_each = var.vms

    vm_name="${each.value.vm_name}${terraform.workspace}"
    vnet_name="${each.value.vnet_name}${terraform.workspace}"
    subnet_name="${each.value.subnet_name}${terraform.workspace}"
    address_space=each.value.address_space
    subnet_prefixes=each.value.subnet_prefixes
    resource_group=azurerm_resource_group.rg.name
    location=azurerm_resource_group.rg.location
}

module "aks" {
    source ="./modules/aks"

    for_each= var.aks

    aks_name="${each.value.aks_name}${terraform.workspace}"
    vm_size=terraform.workspace == "prod" ? "Standard_B2s" : "Standard_D2ps_v5"
    resource_group=azurerm_resource_group.rg.name
    location=azurerm_resource_group.rg.location
    acr_id=module.acr["acr1"].acr_id
}

module "acr" {
    source = "./modules/acr"
    
    for_each= var.acr

    acr_name="${each.value.acr_name}${terraform.workspace}"
    resource_group=azurerm_resource_group.rg.name
    location=azurerm_resource_group.rg.location
}
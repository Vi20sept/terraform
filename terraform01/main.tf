provider "azurerm" {
  features {}
  subscription_id = "a3d75254-95de-48a5-99bb-e0d13deb9d94"
}

resource "azurerm_resource_group" "rg" {
  name     = "terra_rg"
  location = "Central India"
}

module "vm" {
  source = "./modules/vm"

  for_each = var.vms

  vm_name          = each.value.vm_name
  vnet_name        = each.value.vnet_name
  subnet_name      = each.value.subnet_name
  address_space    = each.value.address_space
  subnet_prefix    = each.value.subnet_prefix
  resource_group   = azurerm_resource_group.rg.name
  location         = azurerm_resource_group.rg.location
}
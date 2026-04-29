provider "azurerm" {
  features {}
  subscription_id="a3d75254-95de-48a5-99bb-e0d13deb9d94"
}

resource "azurerm_resource_group" "rg" {
  name     = "devvishalrg01"
  location = "Central India"
}

resource "azurerm_kubernetes_cluster" "aks" {
  name                = "aks-bluegreen"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  dns_prefix          = "bluegreenaks"
  kubernetes_version = "1.32.0"

  default_node_pool {
    name       = "agentpool"
    node_count = 3
    os_sku     = "AzureLinux"
    os_disk_size_gb=30
    vm_size    = "Standard_B2s"
    max_pods=100
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile{
    network_plugin="azure"
    load_balancer_sku="standard"
    outbound_type="loadBalancer"
    network_plugin_mode="overlay"
  }
}
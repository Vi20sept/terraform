resource "azurerm_kubernetes_cluster" "aks" {
    name=var.aks_name
    location=var.location
    resource_group_name=var.resource_group
    dns_prefix="${var.aks_name}-dns"
    node_os_upgrade_channel="None"

    default_node_pool{
        name="agentpool"
        node_count= terraform.workspace == "prod" ? 1 : 1
        vm_size=var.vm_size
        os_sku="AzureLinux"
        os_disk_size_gb=64
        max_pods=30
    }

    identity{
        type="SystemAssigned"
    }

    network_profile{
        network_plugin="azure"
        load_balancer_sku="standard"
        outbound_type="loadBalancer"
        network_plugin_mode="overlay"
    }
}

resource "azurerm_role_assignment" "acr_pull" {
    principal_id=azurerm_kubernetes_cluster.aks.kubelet_identity[0].object_id
    role_definition_name="AcrPull"
    scope=var.acr_id
}
resource "azurerm_virtual_network" "vnet" {
    name=var.vnet_name
    resource_group_name=var.resource_group
    location=var.location
    address_space=var.address_space
}

resource "azurerm_subnet" "subnet" {
    name=var.subnet_name
    resource_group_name=var.resource_group
    virtual_network_name=azurerm_virtual_network.vnet.name
    address_prefixes=var.subnet_prefixes
}

# resource "azurerm_public_ip" "pip" {
#     name="${var.vm_name}-pip"
#     resource_group_name=var.resource_group
#     location=var.location
#     allocation_method="Static"
#     sku="Standard"
# }

resource "azurerm_network_interface" "nic" {
    name="${var.vm_name}-nic"
    resource_group_name=var.resource_group
    location=var.location

    ip_configuration {
      name="internal"
      subnet_id=azurerm_subnet.subnet.id
      private_ip_address_allocation="Dynamic"
    #   public_ip_address_id=azurerm_public_ip.pip.id
    }
}


resource "azurerm_virtual_machine" "vm" {
    name=var.vm_name
    resource_group_name=var.resource_group
    location=var.location
    network_interface_ids=[azurerm_network_interface.nic.id]
    vm_size="Standard_B1ls"

    storage_os_disk{
        name="${var.vm_name}-osdisk"
        caching="ReadWrite"
        create_option="FromImage"
        managed_disk_type="Standard_LRS"
        disk_size_gb=30
        os_type="Linux"
    }

    storage_image_reference{
        publisher="Canonical"
        offer="ubuntuserver"
        sku="18.04-LTS"
        version="latest"
    }

    os_profile{
        computer_name=var.vm_name
        admin_username="admin01"
        admin_password="admin@123456"
    }

    os_profile_linux_config{
        disable_password_authentication=false
    }
}
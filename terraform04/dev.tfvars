vms = {
    vm1 = {
        vm_name="terravm01dev"
         vnet_name="terravnetdev01"
         subnet_name="terrasubnetdev01"
         address_space=["10.0.0.0/16"]
         subnet_prefixes=["10.0.2.0/24"]
    }

    # vm2 = {
    #     vm_name="terravm02dev"
    #      vnet_name="terravnetdev02"
    #      subnet_name="terrasubnetdev02"
    #      address_space=["10.0.0.0/16"]
    #      subnet_prefixes=["10.0.2.0/24"]
    # }
}

aks= {
    aks1= {
        aks_name="terraaksdev01"
        vm_size="Standard_B2s"
    }
}

acr = {
    acr1 = {
        acr_name="terracr01"
    }
}
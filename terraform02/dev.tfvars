vms = {
    vm1 = {
        vm_name="terravm01dev"
        vnet_name="terravnet01dev"
        subnet_name="terrasubnet01dev"
        address_space=["10.3.0.0/16"]
        subnet_prefixes=["10.3.1.0/24"]
    }

    vm2 = {
        vm_name="terravm02dev"
        vnet_name="terravnet02dev"
        subnet_name="terrasubnet02dev"
        address_space=["10.4.0.0/16"]
        subnet_prefixes=["10.4.1.0/24"]
    }
}

aks = {
    aks1 ={
        aks_name="terraaks01dev"
        vm_size="Standard_D2ps_v5"
    }
}

acr = {
    acr1 = {
        acr_name="terraacr01dev"
    }
}
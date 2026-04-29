vms = {
    vm1 = {
        vm_name="terravm01prod"
        vnet_name="terravnet01prod"
        subnet_name="terrasubnet01prod"
        address_space=["10.1.0.0/16"]
        subnet_prefixes=["10.1.1.0/24"]
    }

    vm2 = {
        vm_name="terravm02prod"
        vnet_name="terravnet02prod"
        subnet_name="terrasubnet02prod"
        address_space=["10.2.0.0/16"]
        subnet_prefixes=["10.2.1.0/24"]
    }
}

aks = {
    aks1 ={
        aks_name="terraaks01prod"
        vm_size="Standard_B2s"
    }
}

acr = {
    acr1 = {
        acr_name="terraacr01prod"
    }
}
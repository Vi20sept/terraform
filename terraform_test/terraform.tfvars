aks = {

    aks = {
        aks_name="terraaks01"
        vm_size="Standard_B2s"
    }
}

vms = {
    vm1 = {
         vm_name= "terravm01"
         vnet_name="terravnet01"
         subnet_name="terrasub01"
         address_space=["10.1.0.0/16"]
         subnet_prefixes=["10.1.1.0/24"]
    }

    vm2 = {
        vm_name="terravm02"
        vnet_name="terravnet02"
        subnet_name="terrasub02"
        address_space=["10.2.0.0/16"]
        subnet_prefixes=["10.2.1.0/24"]
    }
}


acr = {

    acr = {
        acr_name="terraacr01"
    }
}


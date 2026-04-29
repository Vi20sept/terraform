variable "vms" {
    description="Map of vms configuration"

    type=map(object({
        vm_name=string
        vnet_name=string
        subnet_name=string
        address_space=list(string)
        subnet_prefixes=list(string)
    }))
}

variable "aks" {
    description="Map of aks configuration"
    type=map(object({
        aks_name=string
        vm_size=string
    }))
}

variable "acr" {
    description="Map of acr configuration"

    type=map(object({
        acr_name=string
    }))
}
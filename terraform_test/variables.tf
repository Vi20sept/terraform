variable "aks" {
    description = "Map of Aks configuration"
    type= map(object({
        aks_name=string 
        vm_size=string
    }))
}

variable "vms" {
    description = "Map of Vm configuration"
    type =map(object({
        vm_name=string
        vnet_name=string
        subnet_name=string
        address_space=list(string)
        subnet_prefixes=list(string)
    }))
}


variable "acr" {
    description = "Map of ACR configuration"
    type= map(object({
        acr_name=string
    }))
}
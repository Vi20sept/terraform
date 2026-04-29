variable "vms" {
    description = "Map of vm configuration"

    type=map(object({
        vm_name=string
        vnet_name=string
        subnet_name=string
        address_space=list(string)
        subnet_prefixes=list(string)
    }))
}
variable "vms" {
  description = "Map of VM configurations"
  type = map(object({
    name           = string
    vnet_name      = string
    subnet_name    = string
    address_space  = list(string)
    subnet_prefix  = list(string)
  }))
}
vms = {
  vm1 = {
    vm_name           = "terra-vm01"
    vnet_name      = "terra-vnet01"
    subnet_name    = "terra-sub01"
    address_space  = ["10.0.0.0/16"]
    subnet_prefix  = ["10.0.1.0/24"]
  }

  vm2 = {
    vm_name           = "terra-vm02"
    vnet_name      = "terra-vnet02"
    subnet_name    = "terra-sub02"
    address_space  = ["10.1.0.0/16"]
    subnet_prefix  = ["10.1.1.0/24"]
  }
}
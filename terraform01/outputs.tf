output "vm_names" {
  value = [for vm in var.vms : vm.name]
}
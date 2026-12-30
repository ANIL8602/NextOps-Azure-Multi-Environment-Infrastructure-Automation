
output "virtual_machine_ids" {
  value = {
    for key, vm in azurerm_linux_virtual_machine.vm :
    key => vm.id
  }
}

output "virtual_machine_private_ips" {
  value = {
    for key, nic in azurerm_network_interface.nic :
    key => nic.private_ip_address
  }
}

output "network_interface_ids" {
  value = {
    for key, nic in azurerm_network_interface.nic :
    key => nic.id
  }
}

output "network_security_group_association_ids" {
  value = {
    for key, association in azurerm_network_interface_security_group_association.association :
    key => association.id
  }
}

output "public_ip_addresses" {
  value = {
    for key, pip in azurerm_public_ip.pip :
    key => pip.ip_address
  }
}
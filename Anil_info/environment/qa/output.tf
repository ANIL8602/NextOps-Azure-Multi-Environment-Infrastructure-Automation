# Resource Group Outputs  

output "resource_group_names" {
  value = module.resource_group.resource_group_names
}

output "resource_group_locations" {
  value = module.resource_group.resource_group_locations
}

# Virtual Network Outputs   

output "virtual_network_names" {
  value = module.virtual_network.virtual_network_names
}

output "virtual_network_ids" {
  value = module.virtual_network.virtual_network_ids
}

# Subnet Outputs


output "subnet_names" {
  value = module.subnet.subnet_names
}

output "subnet_ids" {
  value = module.subnet.subnet_ids
}

# Virtual Machine Outputs


output "virtual_machine_ids" {
  value = module.virtual_machine.virtual_machine_ids
}

output "virtual_machine_private_ips" {
  value = module.virtual_machine.virtual_machine_private_ips
}

output "vm_public_ips" {
  value = module.virtual_machine.public_ip_addresses
}

output "network_interface_ids" {
  value = module.virtual_machine.network_interface_ids
}

output "network_security_group_association_ids" {
  value = module.virtual_machine.network_security_group_association_ids
}


# Network Security Group Outputs


output "network_security_group_names" {
  value = module.network_security_group.network_security_group_names
}

output "network_security_group_ids" {
  value = module.network_security_group.network_security_group_ids
}

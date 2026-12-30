# Resource Group

module "resource_group" {

  source = "../../modules/azurerm_resource_group"

  resource_groups = var.resource_groups

}

# Virtual Network

module "virtual_network" {

  depends_on = [module.resource_group]

  source = "../../modules/azurerm_virtual_network"

  virtual_networks = var.virtual_networks

  resource_group_names = module.resource_group.resource_group_names

}

# Subnet


module "subnet" {

  depends_on = [module.resource_group, module.virtual_network]

  source = "../../modules/azurerm_subnet"

  subnets = var.subnets

  resource_group_names = module.resource_group.resource_group_names

  virtual_network_names = module.virtual_network.virtual_network_names

}

# Virtual Machine


module "virtual_machine" {

  depends_on = [module.resource_group, module.subnet, module.network_security_group]

  source = "../../modules/azurerm_virtual_machine"

  virtual_machines = var.virtual_machines

  resource_group_names = module.resource_group.resource_group_names

  subnet_ids = module.subnet.subnet_ids

  network_security_group_ids = module.network_security_group.network_security_group_ids

}

# Network Security Group


module "network_security_group" {

  depends_on = [module.resource_group]

  source = "../../modules/network_security_group"

  network_security_groups = var.network_security_groups

  resource_group_names = module.resource_group.resource_group_names

}

# Resource Group Configurations

variable "resource_groups" {
  description = "Dev Resource Group configuration"

  type = map(object({
    name     = string
    location = string
  }))
}

# Virtual Network Configurations

variable "virtual_networks" {
  description = "Dev Virtual Network configuration"

  type = map(object({
    name               = string
    location           = string
    address_space      = list(string)
    resource_group_key = string
  }))
}

# Subnet Configurations

variable "subnets" {
  description = "Dev subnet configurations"

  type = map(object({
    name                = string
    address_prefixes    = list(string)
    resource_group_key  = string
    virtual_network_key = string
  }))
}

# Virtual Machine Configurations


variable "virtual_machines" {

  type = map(object({

    name           = string
    location       = string
    vm_size        = string
    admin_username = string
    admin_password = string

    resource_group_key         = string
    subnet_key                 = string
    network_security_group_key = string

  }))

  sensitive = false
}


# Network Security Group Configurations


variable "network_security_groups" {
  type = map(object({
    name               = string
    location           = string
    resource_group_key = string

    security_rules = list(object({
      name                   = string
      priority               = number
      direction              = string
      access                 = string
      protocol               = string
      destination_port_range = string
      source_address_prefix  = string
    }))
  }))
}


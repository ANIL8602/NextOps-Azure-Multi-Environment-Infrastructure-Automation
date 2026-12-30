
variable "network_security_groups" {
  description = "NSG configurations"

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

variable "resource_group_names" {
  type = map(string)
}

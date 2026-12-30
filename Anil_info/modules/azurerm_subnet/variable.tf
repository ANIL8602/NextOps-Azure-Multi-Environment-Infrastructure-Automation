
variable "subnets" {
  description = "Subnet configurations"

  type = map(object({
    name                = string
    address_prefixes    = list(string)
    resource_group_key  = string
    virtual_network_key = string
  }))
}

variable "resource_group_names" {
  type = map(string)
}

variable "virtual_network_names" {
  type = map(string)
}

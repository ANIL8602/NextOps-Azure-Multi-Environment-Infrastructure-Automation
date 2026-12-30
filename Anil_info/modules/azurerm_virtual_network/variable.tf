
variable "virtual_networks" {
  description = "Virtual Network configurations"

  type = map(object({
    name               = string
    location           = string
    address_space      = list(string)
    resource_group_key = string
  }))
}

variable "resource_group_names" {
  description = "Resource Group names"
  type        = map(string)
}

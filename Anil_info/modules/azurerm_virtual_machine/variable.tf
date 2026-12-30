
variable "virtual_machines" {
  description = "Linux VM configurations"

  type = map(object({
    name                       = string
    location                   = string
    vm_size                    = string
    admin_username             = string
    admin_password             = string
    resource_group_key         = string
    subnet_key                 = string
    network_security_group_key = string
  }))

  sensitive = false
}

variable "resource_group_names" {
  type = map(string)
}

variable "subnet_ids" {
  type = map(string)
}

variable "network_security_group_ids" {
  type = map(string)
}

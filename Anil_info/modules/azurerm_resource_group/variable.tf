
variable "resource_groups" {
  description = "Resource Group configurations"

  type = map(object({
    name     = string
    location = string
  }))
}

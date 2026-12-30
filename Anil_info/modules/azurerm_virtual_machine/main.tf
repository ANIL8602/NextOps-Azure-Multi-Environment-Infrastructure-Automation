# Public IP

resource "azurerm_public_ip" "pip" {

  for_each = var.virtual_machines

  name                = "${each.value.name}-pip"
  location            = each.value.location
  resource_group_name = var.resource_group_names[each.value.resource_group_key]

  allocation_method = "Static"
  sku               = "Standard"

}


# 1. Network Interface

resource "azurerm_network_interface" "nic" {

  for_each = var.virtual_machines

  name                = "${each.value.name}-nic"
  location            = each.value.location
  resource_group_name = var.resource_group_names[each.value.resource_group_key]

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_ids[each.value.subnet_key]
    private_ip_address_allocation = "Dynamic"

    public_ip_address_id = azurerm_public_ip.pip[each.key].id
  }
}


# 2. NSG Association

resource "azurerm_network_interface_security_group_association" "association" {

  for_each = var.virtual_machines

  network_interface_id = azurerm_network_interface.nic[each.key].id

  network_security_group_id = var.network_security_group_ids[
    each.value.network_security_group_key
  ]

}


# 3. Linux Virtual Machine

resource "azurerm_linux_virtual_machine" "vm" {

  for_each = var.virtual_machines

  name                = each.value.name
  location            = each.value.location
  resource_group_name = var.resource_group_names[each.value.resource_group_key]

  size           = each.value.vm_size
  admin_username = each.value.admin_username
  admin_password = each.value.admin_password

  disable_password_authentication = false

  network_interface_ids = [
    azurerm_network_interface.nic[each.key].id
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

source_image_reference {
  publisher = "Canonical"
  offer     = "0001-com-ubuntu-server-jammy"
  sku       = "22_04-lts-gen2"
  version   = "latest"
}

  depends_on = [
    azurerm_network_interface_security_group_association.association
  ]
}

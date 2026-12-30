# Resource Group Configurations

resource_groups = {

  main = {
    name     = "nextops-rg-prod"
    location = "westus"
  }
}

# Virtual Network Configurations

virtual_networks = {

  main = {
    name               = "nextops-vnet-prod"
    location           = "westus"
    address_space      = ["10.20.0.0/16"]
    resource_group_key = "main"
  }

}

# Subnet Configurations

subnets = {

  web = {
    name                = "nextops-subnet-web-prod"
    address_prefixes    = ["10.20.1.0/24"]
    resource_group_key  = "main"
    virtual_network_key = "main"
  }

  app = {
    name                = "nextops-subnet-app-prod"
    address_prefixes    = ["10.20.2.0/24"]
    resource_group_key  = "main"
    virtual_network_key = "main"
  }

  database = {
    name                = "nextops-subnet-database-prod"
    address_prefixes    = ["10.20.3.0/24"]
    resource_group_key  = "main"
    virtual_network_key = "main"
  }

}


# Virtual Machine Configurations


virtual_machines = {

  main = {

    name                       = "nextops-vm-prod"
    location                   = "westus"
    vm_size                    = "Standard_B2ps_v2"

    admin_username             = "azureuser"
    admin_password             = "azure*****@******"

    resource_group_key         = "main"
    subnet_key                 = "web"
    network_security_group_key = "web"

  }

}


# Network Security Group Configurations


network_security_groups = {

  web = {

    name               = "nextops-nsg-web-prod"
    location           = "westus"
    resource_group_key = "main"

    security_rules = [

      {
        name                       = "Allow-SSH"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        destination_port_range     = "22"
        source_address_prefix      = "*"
      },

      {
        name                       = "Allow-HTTP"
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        destination_port_range     = "80"
        source_address_prefix      = "Internet"
      },

      {
        name                       = "Allow-HTTPS"
        priority                   = 120
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        destination_port_range     = "443"
        source_address_prefix      = "Internet"
      }

    ]
  }
}


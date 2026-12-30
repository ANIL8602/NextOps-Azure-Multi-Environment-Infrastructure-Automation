terraform {

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "nextops-rg-infra"
    storage_account_name = "nextopsinfra2133"
    container_name       = "nextops-dev-container"
    key                  = "terraform.tfstate"
  }
}

provider "azurerm" {
  features {}

}

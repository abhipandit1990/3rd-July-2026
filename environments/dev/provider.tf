terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.80.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "infosys"
    storage_account_name = "storageatfstate"
    container_name       = "tfstatecontainer"
    key                  = "dev.tfstate"

  }
}
provider "azurerm" {
  features {}
}

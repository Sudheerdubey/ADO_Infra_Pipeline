terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      #version = "=4.80.0"
    }
  }
  # backend "azurerm" {
  #   resource_group_name  = "sudheer_backend"
  #   storage_account_name = "sudheerbackendsf"
  #   container_name       = "prodremotestatefile"
  #   key                  = "tfstate"
  # }
}

provider "azurerm" {
  features {}
}
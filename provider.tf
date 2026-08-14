terraform {
  required_version = "1.14.6"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.81.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "common-rg"
    storage_account_name = "azterraformstate"
    container_name       = "tfstate"
    key                  = "dev-terraform.tfstate"
  }
}


provider "azurerm" {
  features {}
}

provider "azurerm" {
  alias = "prod"
  subscription_id = "b42d9a95-79b0-4c69-9014-474ab96bb8fa"
}
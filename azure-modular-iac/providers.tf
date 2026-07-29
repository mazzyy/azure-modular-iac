terraform {
  required_version = ">= 1.5"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "tfstate-rg"
    storage_account_name = "tfstate1088228020"
    container_name       = "tfstate"
    # key is supplied at init time, per environment
  }
}

provider "azurerm" {
  features {}
}
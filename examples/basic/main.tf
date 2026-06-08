terraform {
  required_version = ">= 1.9.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

module "rg" {
  source = "../.."

  name     = "rg-example-westeurope"
  location = "westeurope"
  tags = {
    environment = "dev"
    module      = "res-azure-resource-group"
  }
}

output "id" {
  value = module.rg.id
}

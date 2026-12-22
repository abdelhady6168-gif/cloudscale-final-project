terraform {
  required_version = ">= 1.5"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  # Same storage account as Project 2, but a different state file
  backend "azurerm" {
    resource_group_name  = "abdulhadi-yahya-tfstate-rg"
    storage_account_name = "tfstatea2a19e63"
    container_name       = "tfstate"
    key                  = "final.tfstate"
  }
}

# The subscription ID comes from the ARM_SUBSCRIPTION_ID environment variable
provider "azurerm" {
  features {}
}

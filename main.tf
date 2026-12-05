terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0" # Specifies the AzureRM provider version family
    }
  }
}

provider "azurerm" {
  features {} # This block is required for the AzureRM provider to function
  resource_provider_registrations = "none"
}
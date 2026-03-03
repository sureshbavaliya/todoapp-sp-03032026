terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.62.1"
    }
  }
}

provider "azurerm" {
 features {}
 subscription_id = "542f267c-b643-4c81-83b4-49de89d81010"
}
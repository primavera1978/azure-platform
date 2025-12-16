terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.45.0"
    }
  }
}

provider "azurerm" {
  features {}
}

provider "azurerm" {
  features {
  }

  alias                      = "Landing_Zone_Connectivity"
  subscription_id            = data.azurerm_subscription.sub-ckg-connectivity.subscription_id
  tenant_id                  = var.tenant_id
  skip_provider_registration = true

}

provider "azurerm" {
  features {}
  subscription_id            = data.azurerm_subscription.sub-ckg-management.subscription_id
  skip_provider_registration = true
}
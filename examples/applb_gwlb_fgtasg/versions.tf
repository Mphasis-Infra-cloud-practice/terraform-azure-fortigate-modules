terraform {
  required_version = ">= 1.3, < 2.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.13"
    }
    http = {
      source = "hashicorp/http"
    }
    random = {
      source = "hashicorp/random"
    }
  }
}

provider "azurerm" {
  features {
    resource_group {
      prevent_deletion_if_contains_resources = false
    }
  }
  client_id       = var.az_clientid
  client_secret   = var.az_clientsecret
  tenant_id       = var.az_tenantid
  subscription_id = var.az_sub1_id
  #subscription_id = var.azure_subscription_id
}

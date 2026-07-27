terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=4.1.0"
    }
  }
}


provider "azurerm" {

  features {}
  subscription_id = "1d6c68c7-c1f0-4418-bfc4-620d22df9772"
}



resource "azurerm_resource_group" "rgdd11" {
  for_each = var.var_name
  name     = each.key 
  location = each.value
  
}

resource "azurerm_storage_account" "stg1" {
    for_each = var.var_stg111
  name                     =  each.value.name
  location                 =  each.value.location
  resource_group_name      =  each.value.resource_group_name
  account_tier              = each.value.account_tier
  account_replication_type =  each.value.account_replication_type


}
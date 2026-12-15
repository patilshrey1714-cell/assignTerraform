data "azurerm_client_config" "current" {}

data "azurerm_resource_group" "existing_rg" {
  name = "rg-shreya-tf-demo-dev"
}

import {
  to = azurerm_resource_group.imported_rg
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-shreya-tf-demo-dev"
}

resource "azurerm_resource_group" "imported_rg" {
  name     = "rg-shreya-tf-demo-dev"
  location = "Central India"
}

output "current_subscription_id" {
  value = data.azurerm_client_config.current.subscription_id
}

output "existing_rg_location" {
  value = data.azurerm_resource_group.existing_rg.location
}

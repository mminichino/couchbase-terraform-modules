resource "azurerm_cosmosdb_account" "account" {
  name                = "cosmos-${var.id}"
  location            = var.location
  resource_group_name = var.resource_group_name
  offer_type          = "Standard"
  kind                = "GlobalDocumentDB"
  tags                = var.tags

  consistency_policy {
    consistency_level = var.consistency_level
  }

  geo_location {
    location          = var.location
    failover_priority = 0
  }

  public_network_access_enabled     = true
  local_authentication_enabled      = true
  is_virtual_network_filter_enabled = false
}

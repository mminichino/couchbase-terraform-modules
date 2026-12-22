output "account_name" {
  value = azurerm_cosmosdb_account.account.name
}

output "endpoint" {
  value = azurerm_cosmosdb_account.account.endpoint
}

output "primary_key" {
  value     = azurerm_cosmosdb_account.account.primary_key
  sensitive = true
}

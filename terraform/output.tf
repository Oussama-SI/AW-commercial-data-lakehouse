output "resource_group_id" {
  value = azurerm_resource_group.training.id
}

output "databricks_workspace_id" {
  value = azurerm_databricks_workspace.training.id
}

output "oussama_dbx_adf_system_asigned_id" {
  value = azurerm_data_factory.training.identity[0].principal_id
}

output "data_factory_principal_id" {
  value = azurerm_data_factory.training.identity[0].principal_id
}

output "storage_account_id" {
  value = azurerm_storage_account.training.id
}

output "sql_server_id" {
  value = azurerm_mssql_server.training.id
}

# output "sql_database_id" {
#   value = azurerm_mssql_database.commercial.id
# }

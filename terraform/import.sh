terraform import azurerm_resource_group.training /subscriptions/3bedde34-c58a-4d13-9e9e-394584c83829/resourceGroups/rg-dbx-training

terraform import azurerm_databricks_access_connector.training /subscriptions/3bedde34-c58a-4d13-9e9e-394584c83829/resourceGroups/rg-dbx-training/providers/Microsoft.Databricks/accessConnectors/ac-aw-webelian-training

terraform import azurerm_databricks_workspace.training /subscriptions/3bedde34-c58a-4d13-9e9e-394584c83829/resourceGroups/rg-dbx-training/providers/Microsoft.Databricks/workspaces/dbx-webillian-training

terraform import azurerm_data_factory.training /subscriptions/3bedde34-c58a-4d13-9e9e-394584c83829/resourceGroups/rg-dbx-training/providers/Microsoft.DataFactory/factories/adf-adventwork

terraform import azurerm_key_vault.juffle_shop_pkeys /subscriptions/3bedde34-c58a-4d13-9e9e-394584c83829/resourceGroups/rg-dbx-training/providers/Microsoft.KeyVault/vaults/juffle-shop-pkeys

terraform import azurerm_key_vault.kv_dbx_trining /subscriptions/3bedde34-c58a-4d13-9e9e-394584c83829/resourceGroups/rg-dbx-training/providers/Microsoft.KeyVault/vaults/kv-dbx-trining

terraform import azurerm_storage_account.training /subscriptions/3bedde34-c58a-4d13-9e9e-394584c83829/resourceGroups/rg-dbx-training/providers/Microsoft.Storage/storageAccounts/sadbxoussama

terraform import azurerm_mssql_server.training /subscriptions/3bedde34-c58a-4d13-9e9e-394584c83829/resourceGroups/rg-dbx-training/providers/Microsoft.Sql/servers/db-server-webelian-training

terraform import azurerm_mssql_database.commercial /subscriptions/3bedde34-c58a-4d13-9e9e-394584c83829/resourceGroups/rg-dbx-training/providers/Microsoft.Sql/servers/db-server-webelian-training/databases/commercial-db
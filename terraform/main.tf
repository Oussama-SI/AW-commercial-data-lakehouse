resource "azurerm_resource_group" "training" {
  name     = var.resource_group_name
  location = var.location_primary
  tags     = var.tags
}

resource "azurerm_databricks_access_connector" "training" {
  name                = "ac-aw-webelian-training"
  resource_group_name = azurerm_resource_group.training.name
  location            = azurerm_resource_group.training.location

  identity {
    type = "SystemAssigned"
  }

  tags = var.tags
}

resource "azurerm_databricks_workspace" "training" {
  name                        = "dbx-oussama18bourrous"
  resource_group_name         = azurerm_resource_group.training.name
  location                    = azurerm_resource_group.training.location
  sku                         = "premium"
  managed_resource_group_name = var.databricks_managed_rg_name

  public_network_access_enabled = true
  # network_security_group_rules_required = "NoAzureDatabricksRules"

  custom_parameters {
    no_public_ip             = true
    storage_account_name     = "dbxst2026x7k92m4q"
    storage_account_sku_name = "Standard_ZRS"
    #     virtual_network_address_prefix = "10.139"
    nat_gateway_name = "nat-gateway"
    public_ip_name   = "nat-gw-public-ip"
  }
  tags = var.tags
}

resource "azurerm_role_assignment" "adf_contributor" {
  scope                = azurerm_databricks_workspace.training.id
  role_definition_name = "Contributor"
  principal_id         = azurerm_data_factory.training.identity[0].principal_id
  principal_type       = "ServicePrincipal"
}

### ADF =========================================================

resource "azurerm_data_factory" "training" {
  name                   = "adf-oussama18bourrous"
  location               = azurerm_resource_group.training.location
  resource_group_name    = azurerm_resource_group.training.name
  public_network_enabled = true

  identity {
    type = "SystemAssigned"
  }

  github_configuration {
    git_url            = "https://github.com"
    account_name       = "Oussama-SI"
    repository_name    = "AW-commercial-data-lakehouse"
    branch_name        = "main"
    root_folder        = "/adf-workloads"
    publishing_enabled = true
  }

  tags = var.tags
}

# resource "azurerm_key_vault" "juffle_shop_pkeys" {
#   name                          = "juffle-shop-pkeys"
#   location                      = azurerm_resource_group.training.location
#   resource_group_name           = azurerm_resource_group.training.name
#   tenant_id                     = var.tenant_id
#   sku_name                      = "standard"
#   soft_delete_retention_days    = 10
#   purge_protection_enabled      = false
#   public_network_access_enabled = true
#   enable_rbac_authorization     = false

#   network_acls {
#     bypass         = "None"
#     default_action = "Allow"
#   }
# }

# resource "azurerm_key_vault_access_policy" "kv_admin" {
#   key_vault_id = azurerm_key_vault.juffle_shop_pkeys.id
#   tenant_id    = var.tenant_id
#   object_id    = var.key_vault_admin_object_id

#   key_permissions = [
#     "Get", "List", "Update", "Create", "Import", "Delete", "Recover",
#     "Backup", "Restore", "GetRotationPolicy", "SetRotationPolicy", "Rotate"
#   ]

#   secret_permissions = [
#     "Get", "List", "Set", "Delete", "Recover", "Backup", "Restore"
#   ]

# #   certificate_permissions = [
# #     "Get", "List", "Update", "Create", "Import", "Delete", "Recover",
# #     "Backup", "Restore", "ManageContacts", "ManageIssuers", "GetIssuers",
# #     "ListIssuers", "SetIssuers", "DeleteIssuers"
# #   ]
# }

# resource "azurerm_key_vault_access_policy" "kv_adf" {
#   key_vault_id = azurerm_key_vault.juffle_shop_pkeys.id
#   tenant_id    = var.tenant_id
#   object_id    = azurerm_data_factory.training.identity[0].principal_id

#   key_permissions = [
#     "Get", "UnwrapKey", "WrapKey"
#   ]
# }

### Key Vault ================================================

resource "azurerm_key_vault" "kv_dbx_training" {
  name                          = "kv-dbx-training"
  location                      = azurerm_resource_group.training.location
  resource_group_name           = azurerm_resource_group.training.name
  tenant_id                     = var.tenant_id
  sku_name                      = "standard"
  soft_delete_retention_days    = 10
  purge_protection_enabled      = false
  public_network_access_enabled = true
  rbac_authorization_enabled    = true

  network_acls {
    bypass         = "AzureServices"
    default_action = "Deny"
  }

  tags = {
    databricks-environment = ""
  }
}

resource "azurerm_role_assignment" "dbx_kv_secrets_user" {
  scope                = azurerm_key_vault.kv_dbx_training.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_data_factory.training.identity[0].principal_id
}

resource "azurerm_role_assignment" "my_kv_secrets_officer" {
  scope                = azurerm_key_vault.kv_dbx_training.id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = var.portal_user_object_id
}

### storage account ===========================================

resource "azurerm_storage_account" "training" {
  name                             = "sadeoussama18bourrous"
  resource_group_name              = azurerm_resource_group.training.name
  location                         = azurerm_resource_group.training.location
  account_tier                     = "Standard"
  account_replication_type         = "LRS"
  account_kind                     = "StorageV2"
  access_tier                      = "Hot"
  is_hns_enabled                   = true
  public_network_access_enabled    = true
  allow_nested_items_to_be_public  = false
  shared_access_key_enabled        = true
  min_tls_version                  = "TLS1_2"
  https_traffic_only_enabled       = true
  cross_tenant_replication_enabled = false
  allowed_copy_scope               = "AAD"
  default_to_oauth_authentication  = false

  network_rules {
    default_action = "Allow"
    bypass         = ["AzureServices"]
    ip_rules       = ["196.64.4.30"]
  }

  tags = {
    databricks-environment = ""
    Data                   = ""
  }
}

resource "azurerm_storage_container" "adventwork" {
  name                  = "cnt-dbx-adventwork"
  storage_account_id    = azurerm_storage_account.training.id
  container_access_type = "private"
}


### Database ===========================================================

resource "azurerm_mssql_server" "training" {
  name                          = "db-server-oussama-training"
  resource_group_name           = azurerm_resource_group.training.name
  location                      = var.location_sql
  version                       = "12.0"
  administrator_login           = var.sql_admin_login
  administrator_login_password  = var.sql_admin_password
  minimum_tls_version           = "1.2"
  public_network_access_enabled = true

  azuread_administrator {
    login_username              = var.sql_ad_admin_login
    object_id                   = var.sql_ad_admin_object_id
    azuread_authentication_only = false
  }
}

# resource "azurerm_mssql_database" "commercial" {
#   name        = "commercial-db"
#   server_id   = azurerm_mssql_server.training.id
#   sku_name    = "GP_S_Gen5_2"
#   max_size_gb = 32
#   collation   = "SQL_Latin1_General_CP1_CI_AS"

#   auto_pause_delay_in_minutes = 60
#   min_capacity                = 0.5
#   zone_redundant              = false
#   storage_account_type        = "Local"

#   tags = {
#     Database = ""
#   }
# }

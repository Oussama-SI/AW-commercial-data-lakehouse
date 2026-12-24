variable "subscription_id" {
  type = string
}

variable "tenant_id" {
  type = string
}

variable "portal_user_object_id" {
  type = string
}

variable "auth_client_id" {
  type = string
}

variable "auth_client_secret" {
  type      = string
  sensitive = true
}

variable "location_primary" {
  type    = string
  default = "eastus"
}

variable "location_sql" {
  type    = string
  default = "australiaeast"
}

variable "resource_group_name" {
  type    = string
  default = "rg-dbx-training"
}

variable "databricks_managed_rg_name" {
  type    = string
  default = "rg-dbx-webillian-training-managed"
}

variable "sql_admin_login" {
  type    = string
  default = "bourrous"
}

variable "sql_admin_password" {
  type      = string
  sensitive = true
}

variable "sql_ad_admin_login" {
  type = string
}

variable "sql_ad_admin_object_id" {
  type = string
}

# variable "key_vault_admin_object_id" {
#   type = string
# }

variable "tags" {
  type = map(string)
  default = {
    Data = "dev"
  }
}

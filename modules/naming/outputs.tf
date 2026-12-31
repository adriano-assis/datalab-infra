output "resource_group" {
  description = "Nome do Resource Group."
  value       = "rg-${local.suffix}"
}

output "storage_account" {
  description = "Nome da Storage Account (sem hífens)."
  value       = "st${local.suffix_compact}"
}

output "databricks_workspace" {
  description = "Nome do workspace Databricks."
  value       = "dbw-${local.suffix}"
}

output "databricks_access_connector" {
  description = "Nome do Access Connector do Databricks."
  value       = "dbac-${local.suffix}"
}

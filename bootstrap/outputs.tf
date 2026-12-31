output "resource_group_name" {
  description = "Resource Group do state. Use no backend.tf."
  value       = azurerm_resource_group.this.name
}

output "storage_account_name" {
  description = "Storage Account do state. Use no backend.tf."
  value       = azurerm_storage_account.this.name
}

output "resource_group_name" {
  description = "Resource Group do ambiente."
  value       = azurerm_resource_group.this.name
}

output "storage_account_name" {
  description = "Storage Account do data lake."
  value       = module.storage.name
}

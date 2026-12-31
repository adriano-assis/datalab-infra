output "id" {
  description = "ID da Storage Account."
  value       = azurerm_storage_account.this.id
}

output "name" {
  description = "Nome da Storage Account."
  value       = azurerm_storage_account.this.name
}

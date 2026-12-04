output "id" {
  description = "ID do container."
  value       = azurerm_storage_container.this.id
}

output "name" {
  description = "Nome do container."
  value       = azurerm_storage_container.this.name
}

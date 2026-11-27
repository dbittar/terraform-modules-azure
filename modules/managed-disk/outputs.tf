output "id" {
  description = "ID do disco."
  value       = azurerm_managed_disk.this.id
}

output "name" {
  description = "Nome do disco."
  value       = azurerm_managed_disk.this.name
}

output "attached" {
  description = "Indica se o disco foi anexado a uma VM."
  value       = length(azurerm_virtual_machine_data_disk_attachment.this) > 0
}

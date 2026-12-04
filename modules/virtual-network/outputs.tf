output "id" {
  description = "ID da VNet."
  value       = azurerm_virtual_network.this.id
}

output "name" {
  description = "Nome da VNet."
  value       = azurerm_virtual_network.this.name
}

output "address_space" {
  description = "Blocos CIDR da VNet."
  value       = azurerm_virtual_network.this.address_space
}

output "id" {
  description = "ID da subnet."
  value       = azurerm_subnet.this.id
}

output "name" {
  description = "Nome da subnet."
  value       = azurerm_subnet.this.name
}

output "address_prefix" {
  description = "Bloco CIDR da subnet."
  value       = var.address_prefix
}

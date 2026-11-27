output "id" {
  description = "ID da VM."
  value       = azurerm_linux_virtual_machine.this.id
}

output "name" {
  description = "Nome da VM."
  value       = azurerm_linux_virtual_machine.this.name
}

output "private_ip_address" {
  description = "IP privado da VM."
  value       = azurerm_network_interface.this.private_ip_address
}

output "network_interface_id" {
  description = "ID da interface de rede."
  value       = azurerm_network_interface.this.id
}

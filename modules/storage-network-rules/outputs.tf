output "id" {
  description = "ID das regras de rede."
  value       = azurerm_storage_account_network_rules.this.id
}

output "default_action" {
  description = "Ação padrão aplicada."
  value       = azurerm_storage_account_network_rules.this.default_action
}

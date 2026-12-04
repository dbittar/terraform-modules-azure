# Regras de rede (firewall) de uma Storage Account existente. Ao destruir, a conta volta a aceitar todas as redes.
resource "azurerm_storage_account_network_rules" "this" {
  storage_account_id = var.storage_account_id

  default_action             = var.default_action
  bypass                     = var.bypass
  ip_rules                   = var.ip_rules
  virtual_network_subnet_ids = var.subnet_ids
}

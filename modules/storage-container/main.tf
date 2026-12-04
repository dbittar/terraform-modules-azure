# Usa storage_account_id (API de gerenciamento): não depende de chaves nem do firewall da conta.
resource "azurerm_storage_container" "this" {
  name                  = var.name
  storage_account_id    = var.storage_account_id
  container_access_type = "private"
}

# Módulo: storage-network-rules

Define o firewall de uma Storage Account existente (`azurerm_storage_account_network_rules`). Use **um** módulo por conta: não combine com `network_rules` inline em outro código.

## Uso

```hcl
module "rules" {
  source = "git::https://github.com/dbittar/terraform-modules-azure.git//modules/storage-network-rules?ref=v1.2.0"

  storage_account_id = "/subscriptions/<sub>/resourceGroups/<rg>/providers/Microsoft.Storage/storageAccounts/<conta>"
  default_action     = "Deny"
  ip_rules           = ["203.0.113.10"]
}
```

Veja `variables.tf` para todos os inputs e `outputs.tf` para as saídas.

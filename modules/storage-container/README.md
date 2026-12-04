# Módulo: storage-container

Cria um container **privado** em uma Storage Account existente, pela API de gerenciamento (funciona com o firewall da conta ativo).

## Uso

```hcl
module "container" {
  source = "git::https://github.com/dbittar/terraform-modules-azure.git//modules/storage-container?ref=v1.2.0"

  name               = "dados"
  storage_account_id = "/subscriptions/<sub>/resourceGroups/<rg>/providers/Microsoft.Storage/storageAccounts/<conta>"
}
```

Veja `variables.tf` para todos os inputs e `outputs.tf` para as saídas.

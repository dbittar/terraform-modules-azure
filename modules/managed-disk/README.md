# Módulo: managed-disk

Cria um disco gerenciado vazio e, opcionalmente, anexa a uma **VM existente**.

## Uso

```hcl
module "managed_disk" {
  source = "git::https://github.com/dbittar/terraform-modules-azure.git//modules/managed-disk?ref=v1.1.0"

  name                = "disk-dados-001"
  resource_group_name = "rg-app-dev"
  location            = "eastus"
  size_gb             = 128
  sku                 = "StandardSSD_LRS"

  # opcional
  attach_to_vm_id = "/subscriptions/<sub>/resourceGroups/<rg>/providers/Microsoft.Compute/virtualMachines/vm-app-001"
  lun             = 0
}
```

## Inputs

| Nome | Descrição | Tipo | Padrão | Obrigatório |
|------|-----------|------|--------|:-----------:|
| name | Nome do disco | `string` | n/a | sim |
| resource_group_name | Resource Group | `string` | n/a | sim |
| location | Região | `string` | n/a | sim |
| size_gb | Tamanho em GB | `number` | n/a | sim |
| sku | Standard_LRS, StandardSSD_LRS ou Premium_LRS | `string` | `"StandardSSD_LRS"` | não |
| attach_to_vm_id | ID da VM para anexar (vazio = não anexa) | `string` | `""` | não |
| lun | LUN na VM | `number` | `0` | não |
| caching | None, ReadOnly ou ReadWrite | `string` | `"ReadWrite"` | não |
| tags | Tags | `map(string)` | `{}` | não |

## Outputs

| Nome | Descrição |
|------|-----------|
| id | ID do disco |
| name | Nome do disco |
| attached | `true` se foi anexado a uma VM |

## Observações

- O disco e a VM precisam estar na mesma região.
- Cada VM aceita um disco por LUN; escolha um LUN livre.

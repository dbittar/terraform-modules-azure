# Módulo: virtual-machine

Cria uma VM **Linux** com NIC em uma **subnet existente**, **sem IP público** e com acesso **somente por chave SSH** (sem senha).

## Uso

```hcl
module "virtual_machine" {
  source = "git::https://github.com/dbittar/terraform-modules-azure.git//modules/virtual-machine?ref=v1.1.0"

  name                = "vm-app-001"
  resource_group_name = "rg-app-dev"
  location            = "eastus"
  subnet_id           = "/subscriptions/<sub>/resourceGroups/<rg>/providers/Microsoft.Network/virtualNetworks/<vnet>/subnets/<subnet>"
  admin_username      = "azureuser"
  ssh_public_key      = file("~/.ssh/id_ed25519.pub")

  image = {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
  }
}
```

## Inputs

| Nome | Descrição | Tipo | Padrão | Obrigatório |
|------|-----------|------|--------|:-----------:|
| name | Nome da VM | `string` | n/a | sim |
| resource_group_name | Resource Group | `string` | n/a | sim |
| location | Região | `string` | n/a | sim |
| subnet_id | ID da subnet existente | `string` | n/a | sim |
| size | Tamanho da VM | `string` | `"Standard_B2s"` | não |
| admin_username | Usuário administrador | `string` | n/a | sim |
| ssh_public_key | Chave pública SSH | `string` | n/a | sim |
| os_disk_size_gb | Tamanho do disco de SO | `number` | `64` | não |
| os_disk_type | Tipo do disco de SO | `string` | `"StandardSSD_LRS"` | não |
| image | Imagem (publisher, offer, sku) | `object` | n/a | sim |
| tags | Tags | `map(string)` | `{}` | não |

## Outputs

| Nome | Descrição |
|------|-----------|
| id | ID da VM |
| name | Nome da VM |
| private_ip_address | IP privado |
| network_interface_id | ID da NIC |

## Observações

- Sem IP público: o acesso é pela rede privada (VPN, ExpressRoute, Bastion ou outra VM na mesma rede).
- Requer o provider `azurerm` 4.x.

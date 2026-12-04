# Módulo: virtual-network

Cria uma Virtual Network. As subnets são criadas pelo módulo `subnet`.

## Uso

```hcl
module "vnet" {
  source = "git::https://github.com/dbittar/terraform-modules-azure.git//modules/virtual-network?ref=v1.2.0"

  name                = "vnet-app-dev"
  resource_group_name = "rg-app-dev"
  location            = "brazilsouth"
  address_space       = ["10.10.0.0/16"]
}
```

Veja `variables.tf` para todos os inputs e `outputs.tf` para as saídas.

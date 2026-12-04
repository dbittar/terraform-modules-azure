# Módulo: subnet

Cria uma subnet em uma VNet existente.

## Uso

```hcl
module "subnet" {
  source = "git::https://github.com/dbittar/terraform-modules-azure.git//modules/subnet?ref=v1.2.0"

  name                 = "snet-app-001"
  resource_group_name  = "rg-app-dev"
  virtual_network_name = "vnet-app-dev"
  address_prefix       = "10.10.1.0/24"
  service_endpoints    = ["Microsoft.Storage"]
}
```

Veja `variables.tf` para todos os inputs e `outputs.tf` para as saídas.

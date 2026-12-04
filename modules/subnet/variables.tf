variable "name" {
  description = "Nome da subnet."
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group da VNet."
  type        = string
}

variable "virtual_network_name" {
  description = "Nome da VNet existente."
  type        = string
}

variable "address_prefix" {
  description = "Bloco CIDR da subnet (dentro do espaço de endereços da VNet)."
  type        = string
}

variable "service_endpoints" {
  description = "Service endpoints (ex.: Microsoft.Storage)."
  type        = list(string)
  default     = []
}

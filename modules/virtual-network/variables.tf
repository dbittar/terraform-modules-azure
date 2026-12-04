variable "name" {
  description = "Nome da VNet."
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group onde a VNet será criada."
  type        = string
}

variable "location" {
  description = "Região do Azure."
  type        = string
}

variable "address_space" {
  description = "Blocos CIDR da VNet."
  type        = list(string)

  validation {
    condition     = length(var.address_space) > 0
    error_message = "Informe ao menos um bloco CIDR."
  }
}

variable "tags" {
  description = "Tags aplicadas à VNet."
  type        = map(string)
  default     = {}
}

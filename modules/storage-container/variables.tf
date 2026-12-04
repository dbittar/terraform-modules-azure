variable "name" {
  description = "Nome do container (3 a 63 caracteres: minúsculas, números e hífen)."
  type        = string
}

variable "storage_account_id" {
  description = "ID da Storage Account existente."
  type        = string
}

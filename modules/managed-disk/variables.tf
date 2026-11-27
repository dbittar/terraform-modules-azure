variable "name" {
  description = "Nome do disco."
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group onde o disco será criado."
  type        = string
}

variable "location" {
  description = "Região do Azure."
  type        = string
}

variable "size_gb" {
  description = "Tamanho do disco em GB."
  type        = number
}

variable "sku" {
  description = "Tipo do disco: Standard_LRS, StandardSSD_LRS ou Premium_LRS."
  type        = string
  default     = "StandardSSD_LRS"
}

variable "attach_to_vm_id" {
  description = "ID de uma VM existente para anexar o disco. Vazio = não anexa."
  type        = string
  default     = ""
}

variable "lun" {
  description = "LUN do disco na VM (usado somente se attach_to_vm_id for informado)."
  type        = number
  default     = 0
}

variable "caching" {
  description = "Cache do disco na VM: None, ReadOnly ou ReadWrite."
  type        = string
  default     = "ReadWrite"
}

variable "tags" {
  description = "Tags aplicadas ao disco."
  type        = map(string)
  default     = {}
}

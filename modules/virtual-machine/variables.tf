variable "name" {
  description = "Nome da VM (também usado como prefixo da NIC e do disco de SO)."
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group onde a VM será criada."
  type        = string
}

variable "location" {
  description = "Região do Azure."
  type        = string
}

variable "subnet_id" {
  description = "ID de uma subnet existente onde a NIC da VM será conectada."
  type        = string
}

variable "size" {
  description = "Tamanho da VM (ex.: Standard_B2s)."
  type        = string
  default     = "Standard_B2s"
}

variable "admin_username" {
  description = "Usuário administrador (acesso somente por chave SSH)."
  type        = string
}

variable "ssh_public_key" {
  description = "Chave pública SSH (ssh-rsa ou ssh-ed25519)."
  type        = string
}

variable "os_disk_size_gb" {
  description = "Tamanho do disco de SO em GB."
  type        = number
  default     = 64
}

variable "os_disk_type" {
  description = "Tipo do disco de SO."
  type        = string
  default     = "StandardSSD_LRS"
}

variable "image" {
  description = "Imagem do SO (publisher, offer e sku)."
  type = object({
    publisher = string
    offer     = string
    sku       = string
  })
}

variable "tags" {
  description = "Tags aplicadas aos recursos."
  type        = map(string)
  default     = {}
}

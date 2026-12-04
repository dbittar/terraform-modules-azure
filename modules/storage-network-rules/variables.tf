variable "storage_account_id" {
  description = "ID da Storage Account existente."
  type        = string
}

variable "default_action" {
  description = "Ação padrão: Deny ou Allow."
  type        = string
  default     = "Deny"

  validation {
    condition     = contains(["Deny", "Allow"], var.default_action)
    error_message = "default_action deve ser Deny ou Allow."
  }
}

variable "bypass" {
  description = "Serviços confiáveis que ignoram o firewall (ex.: [\"AzureServices\"])."
  type        = list(string)
  default     = ["AzureServices"]
}

variable "ip_rules" {
  description = "IPs públicos ou blocos CIDR (/0 a /30) liberados."
  type        = list(string)
  default     = []
}

variable "subnet_ids" {
  description = "IDs de subnets liberadas (precisam do service endpoint Microsoft.Storage)."
  type        = list(string)
  default     = []
}

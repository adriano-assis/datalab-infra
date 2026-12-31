variable "location" {
  description = "Região do Azure."
  type        = string
  default     = "brazilsouth"
}

variable "environment" {
  description = "Ambiente cujo state será armazenado."
  type        = string
  default     = "dev"
}

variable "instance" {
  description = "Troque se o nome global da Storage Account já existir."
  type        = string
  default     = "001"
}

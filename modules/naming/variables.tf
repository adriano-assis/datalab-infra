variable "workload" {
  description = "Projeto ou produto atendido pelos recursos."
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9]{1,8}$", var.workload))
    error_message = "Use de 2 a 9 caracteres: minúsculas e números, começando por letra."
  }
}

variable "environment" {
  description = "Ambiente: dev, hml ou prd."
  type        = string

  validation {
    condition     = contains(["dev", "hml", "prd"], var.environment)
    error_message = "O ambiente deve ser dev, hml ou prd."
  }
}

variable "region_short" {
  description = "Abreviação da região, com 3 letras."
  type        = string
  default     = "brs"

  validation {
    condition     = can(regex("^[a-z]{3}$", var.region_short))
    error_message = "Use exatamente 3 letras minúsculas."
  }
}

variable "instance" {
  description = "Instância com 3 dígitos. Troque se um nome global já existir."
  type        = string
  default     = "001"

  validation {
    condition     = can(regex("^[0-9]{3}$", var.instance))
    error_message = "Use exatamente 3 dígitos, por exemplo 001."
  }
}

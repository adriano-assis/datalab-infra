variable "location" {
  description = "Região do Azure."
  type        = string
}

variable "workload" {
  description = "Projeto ou produto atendido pelos recursos."
  type        = string
}

variable "instance" {
  description = "Troque se um nome global já existir."
  type        = string
}

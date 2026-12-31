variable "name" {
  description = "Nome global da Storage Account."
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group de destino."
  type        = string
}

variable "location" {
  description = "Região do Azure."
  type        = string
}

variable "containers" {
  description = "Containers do data lake."
  type        = set(string)
}

variable "tags" {
  description = "Tags aplicadas ao recurso."
  type        = map(string)
}

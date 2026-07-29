variable "name" {
  type        = string
  description = "ACR names are global, alphanumeric only"
}

variable "location" {
  type = string
}

variable "rg_name" {
  type = string
}

variable "tags" {
  type = map(string)
}

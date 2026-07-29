variable "env" {
  type = string
}

variable "location" {
  type    = string
  default = "eastus"
}

variable "node_count" {
  type    = number
  default = 1
}

variable "node_size" {
  type    = string
  default = "Standard_D2as_v7"
}

variable "acr_name" {
  type = string
}
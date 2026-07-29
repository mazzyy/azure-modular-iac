variable "env" {
  type        = string
  description = "Environment name: \"dev\" or \"staging\""
}

variable "location" {
  type        = string
  description = "Azure region"
  default     = "eastus"
}

variable "node_count" {
  type        = number
  description = "Number of AKS default node pool nodes"
  default     = 1
}

variable "node_size" {
  type        = string
  description = "VM size for AKS nodes"
  default     = "Standard_D2as_v7"
}

variable "acr_name" {
  type        = string
  description = "ACR name — must be globally unique (alphanumeric only)"
}

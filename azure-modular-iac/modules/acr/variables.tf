variable "name"     { type = string }   # ACR names are global, alphanumeric only
variable "location" { type = string }
variable "rg_name"  { type = string }
variable "tags"     { type = map(string) }
output "subnet_id" {
  value       = azurerm_subnet.aks_subnet.id
  description = "The ID of the Subnet (needed by the AKS module)"
}
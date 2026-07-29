output "aks_subnet_id" {
  value       = azurerm_subnet.aks.id
  description = "Subnet ID for the AKS node pool"
}

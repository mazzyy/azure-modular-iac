# Create a Resource Group for the AKS Cluster
resource "azurerm_resource_group" "aks_rg" {
  name     = "${var.prefix}-rg"
  location = var.location

  tags = {
    project = "practice"
    env     = "lab"
  }
}

# Create the AKS Cluster
resource "azurerm_kubernetes_cluster" "aks" {
  name                = "${var.prefix}-aks"
  location            = azurerm_resource_group.aks_rg.location
  resource_group_name = azurerm_resource_group.aks_rg.name
  dns_prefix          = "${var.prefix}-k8s"

  # Use the Free tier to save your credits
  sku_tier = "Free"

   default_node_pool {
    name       = "default"
    node_count = 1
    vm_size    = "Standard_D2as_v7"   # was Standard_B2s
  }

  identity {
    type = "SystemAssigned"
  }

  tags = {
    project = "practice"
    env     = "lab"
  }
}
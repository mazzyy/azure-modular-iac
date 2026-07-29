resource "azurerm_container_registry" "acr" {
  name                = var.name
  resource_group_name = var.rg_name
  location            = var.location
  sku                 = "Basic"      # cheapest tier, fine for practice
  admin_enabled       = false        # use identity, not admin keys
  tags                = var.tags
}
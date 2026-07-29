locals {
  prefix = "azlab-${var.env}"
  tags = {
    project = "practice"
    env     = var.env
  }
}

resource "azurerm_resource_group" "rg" {
  name     = "${local.prefix}-rg"
  location = var.location
  tags     = local.tags
}

module "network" {
  source   = "./modules/network"
  prefix   = local.prefix
  location = var.location
  rg_name  = azurerm_resource_group.rg.name
  tags     = local.tags
}

module "acr" {
  source   = "./modules/acr"
  name     = var.acr_name
  location = var.location
  rg_name  = azurerm_resource_group.rg.name
  tags     = local.tags
}

module "aks" {
  source     = "./modules/aks"
  prefix     = local.prefix
  location   = var.location
  rg_name    = azurerm_resource_group.rg.name
  subnet_id  = module.network.aks_subnet_id
  acr_id     = module.acr.id
  node_count = var.node_count
  node_size  = var.node_size
  tags       = local.tags
}
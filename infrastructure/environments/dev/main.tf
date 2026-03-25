/*

# Resource Group
resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location

  tags = var.tags
}

# Network Module
module "network" {
  source = "../../modules/network"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  vnet_name           = var.vnet_name
  address_space       = var.vnet_address_space
  subnets             = var.subnets
}

# Application Gateway Public IP
resource "azurerm_public_ip" "appgw_pip" {
  name                = "${var.app_gateway_name}-pip"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  allocation_method   = "Static"
  sku                 = "Standard"

  tags = var.tags
}

# App Gateway Module
module "app_gateway" {
  source = "../../modules/app_gateway"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  app_gateway_name    = var.app_gateway_name
  subnet_id           = module.network.subnet_ids["appgw"]
  public_ip_id        = azurerm_public_ip.appgw_pip.id
  tags                = var.tags
}

# AKS Module
module "aks" {
  source = "../../modules/aks"

  resource_group_name   = azurerm_resource_group.rg.name
  location              = azurerm_resource_group.rg.location
  cluster_name          = var.cluster_name
  dns_prefix            = var.dns_prefix
  node_count            = var.node_count
  vm_size               = var.vm_size
  vnet_subnet_id        = module.network.subnet_ids["aks"]
  app_gateway_name      = var.app_gateway_name
  app_gateway_subnet_id = module.network.subnet_ids["appgw"]
  tags                  = var.tags
}

# AGIC Module
module "agic" {
  source = "../../modules/agic"

  app_gateway_id          = module.app_gateway.app_gateway_id
  aks_identity_principal_id = module.aks.cluster_identity_principal_id
  app_gateway_subnet_id   = module.network.subnet_ids["appgw"]
}

# Security Module
module "security" {
  source = "../../modules/security"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  key_vault_name      = var.key_vault_name
  tenant_id           = var.tenant_id
  object_id           = var.object_id
  tags                = var.tags
}
/*

/*
module "security" {
  source = "../../modules/security"
  # Add module inputs here
}
/*
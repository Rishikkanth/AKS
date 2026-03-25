# AGIC (Azure Gateway Ingress Controller) configuration
# This module configures AGIC for the AKS cluster

terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>3.0"
    }
  }
}

# Note: AGIC is typically enabled in the AKS cluster resource
# This module can be used for additional AGIC configuration if needed

resource "azurerm_role_assignment" "agic" {
  scope                = var.app_gateway_id
  role_definition_name = "Contributor"
  principal_id         = var.aks_identity_principal_id
}

resource "azurerm_role_assignment" "agic_subnet" {
  scope                = var.app_gateway_subnet_id
  role_definition_name = "Network Contributor"
  principal_id         = var.aks_identity_principal_id
}
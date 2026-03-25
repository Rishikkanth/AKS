output "app_gateway_id" {
  description = "ID of the Application Gateway"
  value       = azurerm_application_gateway.appgw.id
}

output "app_gateway_name" {
  description = "Name of the Application Gateway"
  value       = azurerm_application_gateway.appgw.name
}

output "backend_address_pool_id" {
  description = "ID of the backend address pool"
  value       = azurerm_application_gateway.appgw.backend_address_pool[0].id
}
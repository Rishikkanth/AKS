variable "app_gateway_id" {
  description = "ID of the Application Gateway"
  type        = string
}

variable "aks_identity_principal_id" {
  description = "Principal ID of the AKS managed identity"
  type        = string
}

variable "app_gateway_subnet_id" {
  description = "ID of the Application Gateway subnet"
  type        = string
}
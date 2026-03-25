variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "app_gateway_name" {
  description = "Name of the Application Gateway"
  type        = string
}

variable "sku_name" {
  description = "SKU name for Application Gateway"
  type        = string
  # default     = "Standard_v2"
}

variable "sku_tier" {
  description = "SKU tier for Application Gateway"
  type        = string
  # default     = "Standard_v2"
}

variable "capacity" {
  description = "Capacity for Application Gateway"
  type        = number
  # default     = 2
}

variable "subnet_id" {
  description = "ID of the subnet for Application Gateway"
  type        = string
}

variable "public_ip_id" {
  description = "ID of the public IP for Application Gateway"
  type        = string
}

variable "tags" {
  description = "Tags for the resources"
  type        = map(string)
  # default     = {}
}
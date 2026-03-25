variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "cluster_name" {
  description = "Name of the AKS cluster"
  type        = string
}

variable "dns_prefix" {
  description = "DNS prefix for the cluster"
  type        = string
}

variable "node_count" {
  description = "Number of nodes in the default node pool"
  type        = number
  # default     = 3
}

variable "vm_size" {
  description = "VM size for the nodes"
  type        = string
  # default     = "Standard_DS2_v2"
}

variable "vnet_subnet_id" {
  description = "ID of the subnet for the cluster"
  type        = string
}

variable "app_gateway_name" {
  description = "Name of the Application Gateway"
  type        = string
}

variable "app_gateway_subnet_id" {
  description = "ID of the subnet for Application Gateway"
  type        = string
}

variable "tags" {
  description = "Tags for the resources"
  type        = map(string)
  # default     = {}
}
resource_group_name = "aks-rg-prod"
location            = "East US"
environment         = "prod"

vnet_name = "aks-vnet-prod"
vnet_address_space = ["10.2.0.0/16"]

subnets = {
  aks = {
    address_prefixes = ["10.2.1.0/24"]
    security_rules = [
      {
        name                       = "allow_http"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      },
      {
        name                       = "allow_https"
        priority                   = 101
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "443"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    ]
  }
  appgw = {
    address_prefixes = ["10.2.2.0/24"]
    security_rules = []
  }
}

cluster_name = "aks-cluster-prod"
dns_prefix   = "aks-prod"
node_count   = 5
vm_size      = "Standard_DS3_v2"

app_gateway_name = "aks-appgw-prod"

key_vault_name = "aks-kv-prod"
# Replace with your actual tenant ID
tenant_id = "00000000-0000-0000-0000-000000000000"
# Replace with your actual object ID (user or service principal)
object_id = "00000000-0000-0000-0000-000000000000"

tags = {
  Environment = "prod"
  Project     = "AKS"
}
output "key_vault_id" {
  description = "ID of the Key Vault"
  value       = azurerm_key_vault.kv.id
}

output "key_vault_uri" {
  description = "URI of the Key Vault"
  value       = azurerm_key_vault.kv.vault_uri
}

output "secret_ids" {
  description = "Map of secret IDs"
  value       = { for k, v in azurerm_key_vault_secret.secrets : k => v.id }
}
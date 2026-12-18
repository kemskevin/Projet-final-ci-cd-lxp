output "resource_group_name" {
  description = "Nom du groupe de ressources"
  value       = azurerm_resource_group.main.name
}

output "vm_name" {
  description = "Nom de la VM"
  value       = azurerm_linux_virtual_machine.prod.name
}

output "public_ip" {
  description = "Adresse IP publique de la VM"
  value       = azurerm_public_ip.main.ip_address
}

output "ssh_command" {
  description = "Commande de connexion SSH"
  value       = "ssh ${var.admin_username}@${azurerm_public_ip.main.ip_address}"
}

output "application_url" {
  description = "URL de notre application"
  value       = "http://${azurerm_public_ip.main.ip_address}:8080"
}
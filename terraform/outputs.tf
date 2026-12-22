output "resource_group" {
  description = "Grupo de recursos creado"
  value       = azurerm_resource_group.rg.name
}

output "vm_name" {
  description = "Nombre de la máquina virtual"
  value       = azurerm_linux_virtual_machine.vm.name
}

output "public_ip" {
  description = "IP pública de la VM"
  value       = azurerm_public_ip.pip.ip_address
}

output "ssh_command" {
  description = "Comando para conectarse a la VM"
  value       = "ssh -i ~/.ssh/solemne2_azure ${var.admin_username}@${azurerm_public_ip.pip.ip_address}"
}

output "app_url" {
  description = "URL del servicio web"
  value       = "http://${azurerm_public_ip.pip.ip_address}"
}

output "grafana_url" {
  description = "URL de Grafana (solo desde admin_cidr)"
  value       = "http://${azurerm_public_ip.pip.ip_address}:3000"
}

output "prometheus_url" {
  description = "URL de Prometheus (solo desde admin_cidr)"
  value       = "http://${azurerm_public_ip.pip.ip_address}:9090"
}

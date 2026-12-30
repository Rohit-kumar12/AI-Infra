output "id" {
  description = "Azure resource ID of the AKS cluster."
  value       = azurerm_kubernetes_cluster.this.id
}

output "name" {
  description = "Name of the AKS cluster."
  value       = azurerm_kubernetes_cluster.this.name
}

output "private_fqdn" {
  description = "Private DNS name of the Kubernetes API server."
  value       = azurerm_kubernetes_cluster.this.private_fqdn
}

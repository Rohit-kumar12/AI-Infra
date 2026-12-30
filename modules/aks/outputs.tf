output "id" {
  description = "Azure resource ID of the AKS cluster."
  value       = azurerm_kubernetes_cluster.this.id
}

output "name" {
  description = "Name of the AKS cluster."
  value       = azurerm_kubernetes_cluster.this.name
}

output "fqdn" {
  description = "Public DNS name of the Kubernetes API server."
  value       = azurerm_kubernetes_cluster.this.fqdn
}

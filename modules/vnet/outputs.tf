output "vnet_id" {
  description = "Azure resource ID of the virtual network."
  value       = azurerm_virtual_network.this.id
}

output "aks_subnet_id" {
  description = "Azure resource ID of the private subnet for AKS nodes."
  value       = azurerm_subnet.aks.id
}

output "resource_group_id" {
  description = "Azure resource ID of the resource group."
  value       = module.resource_group.id
}

output "resource_group_name" {
  description = "Name of the resource group."
  value       = module.resource_group.name
}

output "resource_group_location" {
  description = "Azure region of the resource group."
  value       = module.resource_group.location
}

output "vnet_id" {
  description = "Azure resource ID of the virtual network."
  value       = module.vnet.vnet_id
}

output "aks_subnet_id" {
  description = "Azure resource ID of the private subnet for AKS nodes."
  value       = module.vnet.aks_subnet_id
}

output "aks_id" {
  description = "Azure resource ID of the AKS cluster."
  value       = module.aks.id
}

output "aks_name" {
  description = "Name of the AKS cluster."
  value       = module.aks.name
}

output "aks_fqdn" {
  description = "Public DNS name of the Kubernetes API server."
  value       = module.aks.fqdn
}

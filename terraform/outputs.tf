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

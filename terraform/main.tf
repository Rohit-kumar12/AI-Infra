module "resource_group" {
  source = "../modules/resource_group"

  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

module "vnet" {
  source = "../modules/vnet"

  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  vnet_name           = var.vnet_name
  vnet_cidr           = var.vnet_cidr
  aks_subnet_cidr     = var.aks_subnet_cidr
  tags                = var.tags
}

module "aks" {
  source = "../modules/aks"

  name                  = var.aks_name
  resource_group_name   = module.resource_group.name
  location              = module.resource_group.location
  subnet_id             = module.vnet.aks_subnet_id
  api_client_cidr       = var.aks_api_client_cidr
  system_node_vm_size   = var.aks_system_node_vm_size
  system_node_min_count = var.aks_system_node_min_count
  system_node_max_count = var.aks_system_node_max_count
  extra_node_vm_size    = var.aks_extra_node_vm_size
  extra_node_min_count  = var.aks_extra_node_min_count
  extra_node_max_count  = var.aks_extra_node_max_count
  tags                  = var.tags
}

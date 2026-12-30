resource_group_name = "rg-qwen-aks-dev"
location            = "centralindia"

tags = {
  project     = "qwen"
  environment = "dev"
}

vnet_name       = "vnet-qwen-aks-dev"
vnet_cidr       = "10.20.0.0/16"
aks_subnet_cidr = "10.20.0.0/22"

aks_name = "aks-qwen-dev"

aks_system_node_vm_size   = "Standard_D4s_v6"
aks_system_node_min_count = 1
aks_system_node_max_count = 2

aks_extra_node_vm_size   = "Standard_NC4as_T4_v3"
aks_extra_node_min_count = 1
aks_extra_node_max_count = 1

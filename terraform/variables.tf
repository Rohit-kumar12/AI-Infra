variable "subscription_id" {
  description = "Azure subscription ID for the resource group."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Azure resource group."
  type        = string
}

variable "location" {
  description = "Azure region for the resource group."
  type        = string
}

variable "tags" {
  description = "Tags to assign to the resource group."
  type        = map(string)
}

variable "vnet_name" {
  description = "Name of the virtual network for AKS."
  type        = string
}

variable "vnet_cidr" {
  description = "IPv4 address range for the virtual network."
  type        = string
}

variable "aks_subnet_cidr" {
  description = "IPv4 address range within the virtual network for AKS nodes."
  type        = string
}

variable "aks_name" {
  description = "Name of the AKS cluster."
  type        = string
}

variable "aks_api_client_cidr" {
  description = "Public IPv4 address allowed to access the Kubernetes API, in /32 notation."
  type        = string
  sensitive   = true
  nullable    = false
}

variable "aks_system_node_vm_size" {
  description = "Azure VM size for the AKS system pool."
  type        = string
}

variable "aks_system_node_min_count" {
  description = "Minimum number of nodes in the AKS system pool."
  type        = number
}

variable "aks_system_node_max_count" {
  description = "Maximum number of nodes in the AKS system pool."
  type        = number
}

variable "aks_extra_node_vm_size" {
  description = "NVIDIA GPU VM size for the Qwen user pool."
  type        = string
}

variable "aks_extra_node_min_count" {
  description = "Minimum number of nodes in the extra AKS user pool."
  type        = number
}

variable "aks_extra_node_max_count" {
  description = "Maximum number of nodes in the extra AKS user pool."
  type        = number
}

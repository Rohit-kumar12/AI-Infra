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
  default     = {}
}

variable "vnet_name" {
  description = "Name of the virtual network for AKS."
  type        = string
  default     = "vnet-qwen-aks-dev"
}

variable "vnet_cidr" {
  description = "IPv4 address range for the virtual network."
  type        = string
  default     = "10.20.0.0/16"
}

variable "aks_subnet_cidr" {
  description = "IPv4 address range within the virtual network for AKS nodes."
  type        = string
  default     = "10.20.0.0/22"
}

variable "aks_name" {
  description = "Name of the private AKS cluster."
  type        = string
  default     = "aks-qwen-dev"
}

variable "aks_system_node_vm_size" {
  description = "Azure VM size for the AKS system pool."
  type        = string
  default     = "Standard_D2s_v3"
}

variable "aks_system_node_min_count" {
  description = "Minimum number of nodes in the AKS system pool."
  type        = number
  default     = 2
}

variable "aks_system_node_max_count" {
  description = "Maximum number of nodes in the AKS system pool."
  type        = number
  default     = 3
}

variable "aks_extra_node_vm_size" {
  description = "NVIDIA GPU VM size for the Qwen user pool."
  type        = string
  default     = "Standard_NC4as_T4_v3"
}

variable "aks_extra_node_min_count" {
  description = "Minimum number of nodes in the extra AKS user pool."
  type        = number
  default     = 0
}

variable "aks_extra_node_max_count" {
  description = "Maximum number of nodes in the extra AKS user pool."
  type        = number
  default     = 1
}

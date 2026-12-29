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

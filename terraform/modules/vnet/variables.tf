variable "resource_group_name" {
  description = "Resource group for the virtual network."
  type        = string
}

variable "location" {
  description = "Azure region for the virtual network."
  type        = string
}

variable "vnet_name" {
  description = "Name of the virtual network."
  type        = string
}

variable "vnet_cidr" {
  description = "IPv4 address range for the virtual network."
  type        = string
}

variable "aks_subnet_cidr" {
  description = "IPv4 address range for AKS nodes."
  type        = string
}

variable "tags" {
  description = "Tags to assign to the virtual network."
  type        = map(string)
}

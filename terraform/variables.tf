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

variable "name" {
  description = "Name of the AKS cluster."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group for the cluster and control plane identity."
  type        = string
}

variable "location" {
  description = "Azure region for AKS."
  type        = string
}

variable "subnet_id" {
  description = "Resource ID of the private subnet for AKS nodes."
  type        = string
}

variable "api_client_cidr" {
  description = "Public IPv4 address allowed to access the Kubernetes API, in /32 notation."
  type        = string
  sensitive   = true
  nullable    = false

  validation {
    condition     = can(cidrnetmask(var.api_client_cidr)) && endswith(var.api_client_cidr, "/32") && var.api_client_cidr != "0.0.0.0/32"
    error_message = "Provide a single public IPv4 address with a /32 prefix for the AKS API."
  }
}

variable "system_node_vm_size" {
  description = "Azure VM size for the Linux system pool."
  type        = string
}

variable "system_node_min_count" {
  description = "Minimum number of nodes in the system pool."
  type        = number

  validation {
    condition     = var.system_node_min_count >= 1 && floor(var.system_node_min_count) == var.system_node_min_count
    error_message = "The system pool minimum must be a positive integer."
  }
}

variable "system_node_max_count" {
  description = "Maximum number of nodes in the system pool."
  type        = number

  validation {
    condition     = var.system_node_max_count >= var.system_node_min_count && floor(var.system_node_max_count) == var.system_node_max_count
    error_message = "The system pool maximum must be an integer at least as large as its minimum."
  }
}

variable "extra_node_vm_size" {
  description = "NVIDIA GPU VM size for the Qwen user pool."
  type        = string
}

variable "extra_node_min_count" {
  description = "Minimum number of nodes in the extra user pool."
  type        = number

  validation {
    condition     = var.extra_node_min_count >= 0 && floor(var.extra_node_min_count) == var.extra_node_min_count
    error_message = "The extra pool minimum must be a nonnegative integer."
  }
}

variable "extra_node_max_count" {
  description = "Maximum number of nodes in the extra user pool."
  type        = number

  validation {
    condition     = var.extra_node_max_count >= max(1, var.extra_node_min_count) && floor(var.extra_node_max_count) == var.extra_node_max_count
    error_message = "The extra pool maximum must be a positive integer at least as large as its minimum."
  }
}

variable "tags" {
  description = "Tags for the AKS cluster and managed identity."
  type        = map(string)
}

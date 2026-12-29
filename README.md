# Azure infrastructure for Qwen on AKS

This project prepares a private subnet for a Qwen deployment on Azure Kubernetes Service (AKS). The current Terraform configuration provisions the resource group and network. The AKS cluster and model deployment are planned.

## Infrastructure

- [Resource group](modules/resource_group) groups the Azure resources for the deployment.
- [VNet](modules/vnet) creates a `10.20.0.0/16` virtual network and a dedicated `10.20.0.0/22` subnet for AKS nodes. The subnet disables Azure's default outbound access.
- [Remote state](terraform/backend.tf) uses Azure Blob Storage with Microsoft Entra ID authentication and state locking.

The cluster configuration will need private API server access and an explicit outbound path for the nodes.

## Preview the infrastructure

Install Terraform and the Azure CLI. The project uses AzureRM 4.81.0. Use an existing storage account and blob container for state, with the Storage Blob Data Contributor role on the container.

```sh
az login
cd terraform
cp backend.hcl.example backend.hcl
```

Set the storage account, resource group, container and state key in `backend.hcl`. Create `terraform.tfvars` with your deployment settings. Git ignores both local files.

```hcl
subscription_id     = "00000000-0000-0000-0000-000000000000"
resource_group_name = "rg-qwen-aks-dev"
location            = "centralindia"

tags = {
  project     = "qwen"
  environment = "dev"
}
```

```sh
terraform init -backend-config=backend.hcl
terraform validate
terraform plan
```

For an existing deployment, use the original state location in `backend.hcl` and run `terraform init -reconfigure -backend-config=backend.hcl` to reuse it.

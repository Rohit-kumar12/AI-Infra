# Azure infrastructure for Qwen on AKS

This project prepares a private subnet for a Qwen deployment on Azure Kubernetes Service (AKS). The current Terraform configuration provisions the resource group and network. The AKS cluster and model deployment are planned.

## Infrastructure

- [Resource group](modules/resource_group) groups the Azure resources for the deployment.
- [VNet](modules/vnet) creates a `10.20.0.0/16` virtual network and a dedicated `10.20.0.0/22` subnet for AKS nodes. The subnet disables Azure's default outbound access.
- [Remote state](terraform/backend.tf) uses Azure Blob Storage with Microsoft Entra ID authentication and state locking.

The cluster configuration will need private API server access and an explicit outbound path for the nodes.

## Run Terraform from GitHub Actions

The [Terraform Resources workflow](.github/workflows/terraform-resources.yml) runs manually from `main` with Terraform 1.14.8 and AzureRM 4.81.0. It uses GitHub OIDC to authenticate with Microsoft Entra ID.

Create a GitHub environment named `tf-infra` and restrict deployments to `main`. Configure an Entra federated credential for that environment. Grant the app's service principal Contributor on the target subscription to create the resource group and Storage Blob Data Contributor on the existing state container.

Add these variables under **Settings → Environments → tf-infra**.

| Variable | Value |
|---|---|
| `AZURE_CLIENT_ID` | Application (client) ID |
| `AZURE_TENANT_ID` | Directory (tenant) ID |
| `AZURE_SUBSCRIPTION_ID` | Target Azure subscription ID |
| `TF_STATE_ACCOUNT` | Storage account name |
| `TF_STATE_CONTAINER` | Blob container name |
| `TF_STATE_KEY` | State blob path, such as `qwen-aks/dev.tfstate` |

Use the existing state location when managing a previous deployment. The workflow targets `rg-qwen-aks-dev` in `centralindia`.

Open **Actions → Terraform Resources → Run workflow**, select `main`, and choose an operation.

- **plan** (default) validates the configuration and prints the proposed changes in the **Terraform plan** step.
- **apply** generates a fresh plan and applies that exact plan in the same run.

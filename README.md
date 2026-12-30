# Azure infrastructure for Qwen on AKS

This project defines the Azure infrastructure for a Qwen deployment on Azure Kubernetes Service (AKS). Terraform provisions the resource group, network and cluster. The Qwen workload is planned.

## Infrastructure

- [Resource group](modules/resource_group) groups the Azure resources for the deployment.
- [VNet](modules/vnet) creates a `10.20.0.0/16` virtual network and a dedicated `10.20.0.0/22` subnet for AKS nodes. The subnet disables Azure's default outbound access.
- [AKS](modules/aks) creates `aks-qwen-dev` with Azure CNI Overlay and a public Kubernetes API restricted by IP address. A Standard Load Balancer provides outbound connectivity.
- [Remote state](terraform/backend.tf) uses Azure Blob Storage with Microsoft Entra ID authentication and state locking.

Both Linux node pools use the private subnet and start at their minimum size. AKS manages the live node counts.

| Pool | VM size | Minimum | Maximum |
|---|---|---:|---:|
| `system` | `Standard_D4s_v6` | 1 | 2 |
| `extra` | `Standard_NC4as_T4_v3` with one NVIDIA T4 and 16 GB of GPU memory | 1 | 1 |

This configuration requests one node per pool. Microsoft documents a [minimum of two AKS system nodes](https://learn.microsoft.com/en-us/azure/aks/use-system-pools), so Azure may reject the single system node. The GPU pool requires 4 vCPUs of NCASv3_T4 family quota and keeps one GPU node running even when idle.

The GPU pool sets `gpu_driver = "None"`. Install the NVIDIA driver and Kubernetes device plugin before scheduling Qwen. The workload needs a `workload: qwen` node selector, a toleration for `nvidia.com/gpu=present:NoSchedule`, and a limit of `nvidia.com/gpu: 1`.

The Kubernetes API uses Microsoft Entra authentication with Azure RBAC. Connect from the public IPv4 address in `AKS_API_CLIENT_CIDR`. If your ISP changes that address, update the GitHub environment variable and rerun the workflow. Grant the operator the Azure Kubernetes Service Cluster User Role and a Kubernetes access role such as Azure Kubernetes Service RBAC Cluster Admin.

Switching the existing private cluster to a public API replaces the cluster. After deployment, verify the operator's role assignments and refresh the local kubeconfig.

```sh
az aks get-credentials -g rg-qwen-aks-dev -n aks-qwen-dev --file ~/.kube/aks-qwen-dev --overwrite-existing
kubelogin convert-kubeconfig -l azurecli --kubeconfig ~/.kube/aks-qwen-dev
kubectl --kubeconfig ~/.kube/aks-qwen-dev get nodes
```

## Run Terraform from GitHub Actions

The [Terraform Resources workflow](.github/workflows/terraform-resources.yml) runs manually from `main` with Terraform 1.14.8 and AzureRM 4.81.0. It uses GitHub OIDC to authenticate with Microsoft Entra ID.

Create a GitHub environment named `tf-infra` and restrict deployments to `main`. Configure an Entra federated credential for that environment. Grant the app's service principal Contributor on the target subscription to create the resource group and Storage Blob Data Contributor on the existing state container.

The workflow also needs permission to create and remove the AKS control plane identity's Network Contributor assignment on the subnet. Grant the pipeline service principal Role Based Access Control Administrator at a scope covering the subnet, with a condition limiting assignments to Network Contributor. If the resource group will be created by the workflow, use the parent subscription as the scope for the initial deployment.

Add these variables under **Settings → Environments → tf-infra**.

| Variable | Value |
|---|---|
| `AZURE_CLIENT_ID` | Application (client) ID |
| `AZURE_TENANT_ID` | Directory (tenant) ID |
| `AZURE_SUBSCRIPTION_ID` | Target Azure subscription ID |
| `AKS_API_CLIENT_CIDR` | Public IPv4 address of the operator's network with a `/32` prefix |
| `TF_STATE_ACCOUNT` | Storage account name |
| `TF_STATE_CONTAINER` | Blob container name |
| `TF_STATE_KEY` | State blob path, such as `qwen-aks/dev.tfstate` |

Use the existing state location when managing a previous deployment. Terraform automatically loads the resource group, region, tags, network and AKS settings from [terraform.tfvars](terraform/terraform.tfvars). The workflow supplies the subscription ID through `TF_VAR_subscription_id` and reads the backend settings from the GitHub environment. Commit changes to `terraform.tfvars` and merge them into `main` for the next run.

Open **Actions → Terraform Resources → Run workflow**, select `main`, and choose an operation.

- **plan** (default) validates the configuration and prints the proposed changes in the **Terraform plan** step.
- **apply** generates a fresh plan and applies that exact plan in the same run.

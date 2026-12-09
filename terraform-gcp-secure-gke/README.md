# Secure GKE Networking with Terraform

A compact Google Cloud networking and Kubernetes infrastructure lab for demonstrating Infrastructure as Code, private worker nodes, IAM and workload isolation. This is a lab design, not a production-ready deployment.

## Architecture

```mermaid
flowchart TD
    A[Administrator trusted public IP] --> B[GKE API authorized networks]
    B --> C[GKE Standard zonal cluster]
    subgraph VPC[Custom global VPC]
      subgraph SUB[Regional subnet]
        C --- D[Private worker node]
        D --- E[Pods with alias IPs]
      end
      D --> N[Cloud NAT]
      R[Cloud Router] -. configuration .-> N
    end
    N --> I[Internet egress]
```

The managed control plane is separate from worker nodes. Cloud Router manages NAT configuration; it is not an inline forwarding appliance.

| Range | Example CIDR |
|---|---|
| Nodes | 10.10.0.0/24 |
| Pods | 10.20.0.0/16 |
| Services | 10.30.0.0/20 |
| Control plane | 172.16.0.0/28 |

All ranges are configurable. Verify non-overlap with other networks before deploying.

## Repository files

- `versions.tf`: Terraform and Google provider requirements and provider configuration.
- `variables.tf`: input declarations, defaults and administrator CIDR validation.
- `terraform.tfvars.example`: sample values; copy to `terraform.tfvars` locally.
- `main.tf`: APIs, VPC, subnet, Cloud Router/NAT, node IAM, cluster and node pool.
- `outputs.tf`: cluster details and kubectl connection command.
- `kubernetes/`: optional demo namespace and default-deny network policy.
- `SECURITY.md`: security controls and limitations.
- `INTERVIEW.md`: explanation and Azure comparisons.

## Prerequisites

An existing dedicated billing-enabled GCP project, Terraform >= 1.6, Google Cloud CLI, kubectl, gke-gcloud-auth-plugin, and authorized IAM permissions to enable APIs, create networking and GKE resources, create/use service accounts and grant the specified node role. The Service Usage API must be available. Confirm regional quota, organizational policies and expected charges. Do not use a production project.

## Configure and deploy

In PowerShell:

```powershell
Copy-Item terraform.tfvars.example terraform.tfvars
notepad terraform.tfvars
```

Replace the example project ID and documentation-only admin IP with your actual trusted public IPv4 address followed by `/32`. Confirm the zone belongs to the selected region. Keep the actual tfvars file private.

```sh
gcloud auth login
gcloud auth application-default login
gcloud config set project YOUR_PROJECT_ID
terraform init
terraform fmt -recursive
terraform validate
terraform plan -out=tfplan
```

Review every change, especially IAM, networking, resource costs and the authorized network. Only apply an acceptable plan:

```sh
terraform apply tfplan
terraform output get_credentials_command
```

Run the command printed by the output. The public API endpoint is IP-restricted, so use the authorized network. IAM and Kubernetes RBAC also apply.

## Validation (read-only)

```sh
kubectl get nodes -o wide
kubectl get pods -A -o wide
kubectl get services -A
kubectl get networkpolicies -A
gcloud compute networks subnets describe gke-lab-subnet --region=us-central1
gcloud compute routers nats describe gke-lab-nat --router=gke-lab-router --region=us-central1
gcloud container clusters describe gke-lab-cluster --zone=us-central1-a
```

Substitute your actual region/zone. Expect Ready nodes, no node external IPs, intended IP ranges, private nodes, authorized administrator CIDR, Workload Identity Federation and Dataplane V2. Configuration checks alone do not prove egress or policy enforcement; test actual workloads before claiming those results.

## Optional workload isolation

These manifests affect only a dedicated demo namespace; confirm kubectl context and that the namespace is not already used by another workload.

```sh
kubectl config current-context
kubectl apply -f kubernetes/namespace.yaml
kubectl apply -f kubernetes/default-deny.yaml
kubectl get networkpolicy -n demo
```

The policy blocks ingress and egress for selected demo pods unless allowed by another policy. This includes DNS and application dependencies. Add explicit allow policies for required flows; do not apply blindly to production. To roll back the policy in the lab:

```sh
kubectl delete -f kubernetes/default-deny.yaml
```

## Cleanup

This destroys the cluster and its workloads and Terraform-managed networking and IAM resources. Confirm no shared resources or valuable workloads depend on the lab, and review the destruction plan first.

```sh
terraform plan -destroy -out=destroy.tfplan
terraform apply destroy.tfplan
```

APIs intentionally remain enabled. Verify the resources have been removed and check billing for leftover resources or charges. Never delete state merely to avoid cleanup.

## Publish to GitHub

Commit source files and the generated `.terraform.lock.hcl`, not credentials, real tfvars, state, saved plans or `.terraform/`. Review `git status`, `git diff --cached` and `git ls-files` before pushing. Do not publish deployment output containing actual environment details.

## Validation status

Draft configuration reviewed against selected official documentation. Terraform CLI/provider validation and live GCP deployment have not been performed by the author of this package. Run the checks above before claiming successful deployment. The provider lock file must be generated by `terraform init`.

## References

- [Google provider cluster resource (7.29.0)](https://registry.terraform.io/providers/hashicorp/google/7.29.0/docs/resources/container_cluster)
- [GKE security hardening](https://docs.cloud.google.com/kubernetes-engine/docs/how-to/hardening-your-cluster)
- [GKE node service accounts](https://docs.cloud.google.com/kubernetes-engine/security/configure-node-service-accounts)

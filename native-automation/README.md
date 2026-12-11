# Native cloud and Kubernetes automation

Provider-backed Terraform projects and an operator-driven multi-tool pipeline.
No billable infrastructure is automatically deployed.

- [Azure AKS Cluster](azure-aks-cluster/)
- [AKS Node Pool](azure-aks-node-pool/)
- [GCP GKE Cluster](gcp-gke-cluster/)
- [End-to-end AKS Pipeline](aks-end-to-end-pipeline/)

Each independent Terraform root has pinned providers, example variable files,
mock plan tests and security/interview documentation.

## Batch 2 â€” Cloud networking and Kubernetes operations

| Project | Purpose |
|---|---|
| [Azure Hub and Spoke](./azure-hub-spoke-network/) | Secure two-way peering |
| [Azure-to-GCP HA VPN](./azure-gcp-ha-vpn/) | Two-phase IKEv2 and BGP |
| [Azure Firewall and UDR](./azure-firewall-routing/) | Inspect Internet egress |
| [Azure Private ACR](./azure-container-registry/) | Private endpoint, disabled public/admin access |
| [GCP Artifact Registry](./gcp-artifact-registry/) | Immutable Docker tags and scoped reader IAM |

## Batch 3 â€” Ingress, service paths, observability and operations

| Project | Purpose |
|---|---|
| [Azure Application Gateway](./azure-application-gateway/) | WAF, TLS and HTTPS backends |
| [Azure VPN Network Monitoring](./azure-vpn-network-monitoring/) | Per-tunnel packet-drop metric alerts |
| [Kubernetes TLS Ingress](./kubernetes-ingress-infrastructure/) | Controller-scoped TLS routing |
| [Kubernetes Services](./kubernetes-service-provisioning/) | ClusterIP and approved private cloud LB |
| [Persistent Storage](./kubernetes-persistent-storage/) | Protected, bounded CSI PVC |

## Batch 4 — Hybrid connectivity, diagnostics and operations

- [Azure Private Dns Resolver](./azure-private-dns-resolver/)
- [Kubernetes Network Policy Provisioning](./kubernetes-network-policy-provisioning/)

## Batch 5 — Cloud diagnostics and workload operations

- [Azure Private Linux Vm](./azure-private-linux-vm/)

## Batch 6 — Cloud diagnostics and workload operations

- [Gcp Private Linux Vm](./gcp-private-linux-vm/)

# Interview walkthrough

## Short explanation (after successful deployment)

I built a small GKE Standard environment using Terraform to demonstrate how Kubernetes integrates with GCP networking. I used a custom global VPC, a regional subnet with separate ranges for nodes, pods and services, and private workers with Cloud NAT for outbound connectivity. I restricted API access to a trusted administrator IP, used a dedicated node service account, and enabled Workload Identity Federation and Dataplane V2. The separate worker pool lets me manage worker lifecycle independently. This is a single-zone lab, not a highly available production design.

If not deployed yet, say you authored the configuration and are preparing to validate it, rather than claiming it runs.

## Key concepts

| GCP | Approximate Azure comparison |
|---|---|
| GKE | AKS |
| Global VPC | Regional VNet |
| Cloud NAT | NAT Gateway |
| Cloud Router | Route Server for dynamic routing (not identical) |
| VPC-native alias IPs | Azure CNI flat networking |
| Workload Identity Federation for GKE | Entra Workload ID |
| VPC firewall rules | NSGs (different scope/model) |

- Why custom VPC? Predictable addressing and network design.
- Why private nodes? Reduce direct internet exposure; NAT provides outbound translation, not filtering.
- Why secondary ranges? VPC-native pod addressing and service IP allocation. ClusterIP services are virtual endpoints, not ordinary VPC-routable hosts.
- Why separate node pool? Independent scaling, machine types and lifecycle management.
- Why workload identity? Short-lived federated credentials instead of service account key files; IAM permissions still need explicit grants.
- Why Dataplane V2? eBPF-based networking and Kubernetes NetworkPolicy enforcement; enabling the dataplane is not the same as deploying policies.
- Troubleshoot pod internet access: check DNS, pod policy, node readiness, routes, firewall, NAT coverage and NAT error logs.
- Production improvements: regional HA, remote state, private administration, explicit policies and IAM, observability, CI/CD, and deletion protection.

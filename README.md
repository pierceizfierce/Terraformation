# Terraformation | Infrastructure as Code & Cloud Network Automation

## Native Cloud and Kubernetes Automation — Batches 1–6

See the [native automation project catalog](./native-automation) for the new provider/API-backed
automation, including security documentation, scoped permissions, mock tests, and
operator-controlled execution. No infrastructure is deployed automatically.

## Cloud Network Engineering Lab Catalog

Explore [60 new cloud network engineering labs](./cloud-network-labs), organized by
routing, security, operations, hybrid connectivity, AWS, Azure, and GCP.

Each lab has documented thresholds, synthetic pass/fail evidence, and a local
validation workflow. These are offline training exercises; they do not collect
live cloud telemetry or deploy resources. Existing featured projects and learning
examples remain available below.

A collection of Terraform projects and infrastructure automation tools
demonstrating cloud networking, infrastructure provisioning, network
security, and configuration validation.

The repository explores practical engineering scenarios across AWS,
Microsoft Azure, Google Cloud Platform, and VMware NSX.

## Featured Projects

| Project | Description |
|---|---|
| [AWS Transit Gateway](./terraform-aws-transit-gateway) | Centralized connectivity, VPC segmentation, shared services, and routing. |
| [Azure Private Endpoint](./terraform-azure-private-endpoint) | Private service connectivity, private DNS, and storage security. |
| [Terraform Firewall Policy Validator](./terraform-firewall-policy-validator) | Python-based analysis of Terraform plans to identify potential firewall security risks. |
| [VMware NSX Microsegmentation](./terraform-nsx-microsegmentation) | Distributed firewall policies, workload segmentation, and network isolation. |
| [GCP Secure GKE](./terraform-gcp-secure-gke) | Kubernetes infrastructure provisioning and cloud network security. |

## Cloud Networking and Infrastructure

### AWS

- Transit Gateway architecture
- VPC connectivity
- Network segmentation
- Centralized routing
- Shared services networking
- Environment isolation

### Microsoft Azure

- Private endpoints
- Private DNS integration
- Virtual network connectivity
- Network security groups
- Private storage connectivity

### Google Cloud Platform

- Google Kubernetes Engine (GKE)
- Kubernetes infrastructure provisioning
- Cloud network configuration
- Infrastructure security

### VMware NSX

- Microsegmentation
- Distributed firewall policies
- Overlay networking
- Workload isolation
- Security group-based policies

## Infrastructure Troubleshooting and Validation

The Terraform Firewall Policy Validator uses Python to analyze
Terraform plan JSON data for potential network security risks.

The project explores:

- Firewall rule auditing
- Overly permissive network access
- Infrastructure configuration validation
- Automated security reporting
- Pre-deployment security checks
- Multi-platform firewall policy analysis
- Structured error handling

Supported policy examples include Azure Network Security Groups,
Google Cloud VPC firewall rules, and VMware NSX firewall policies.

## Technical Skills Demonstrated

- Infrastructure as Code (IaC)
- Terraform and HashiCorp Configuration Language (HCL)
- Terraform modules and variables
- Multi-cloud network engineering
- Enterprise network architecture
- Network routing and segmentation
- Private cloud connectivity
- Infrastructure security
- Kubernetes infrastructure
- Python scripting
- JSON processing
- Automated infrastructure validation
- Git and version control

## Security Practices

- Separation of configuration and sensitive credentials
- Exclusion of Terraform state and local provider files from Git
- Use of illustrative IP addresses and lab configurations
- Least-privilege security principles
- Network segmentation and environment isolation
- Restricted network access
- Pre-deployment infrastructure validation
- Human-reviewed infrastructure changes

## Testing and Documentation

Projects include, where applicable:

- Commented Terraform configuration
- Python automation scripts
- Architecture and configuration documentation
- Mock network configurations
- Example variables
- Terraform validation and tests
- Python unit tests
- Security considerations
- Example reports

## Getting Started

Each project contains its own README with project-specific
requirements, configuration details, and validation instructions.

Review the documentation before initializing or deploying
any infrastructure.

## Disclaimer

These projects are intended for personal labs, technical
demonstrations, and professional development.

They explore infrastructure design and automation concepts
and are not represented as validated production deployments.

All configurations should be reviewed, tested, and approved
before deployment to live infrastructure.

## Automated testing

See [GitHub Actions CI](./CI.md) for the offline validation workflow, local test commands and security scope.

## Native Reference Template Library

Explore the [complete reference-template index](reference-templates/README.md): 80 independent native Terraform HCL templates with commented inputs, synthetic examples, complete resource/module option references, security guidance, and offline validation. These references are separate from the deployable portfolio labs; no live infrastructure is deployed by their default mock/render tests.

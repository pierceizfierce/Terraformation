# End-to-End AKS Automation Pipeline


This project coordinates the native AKS and node-pool Terraform roots, Ansible
application deployment, and Python Service/EndpointSlice diagnostics across the three
repositories. Run inside a Linux/WSL controller with Terraform, Python, Ansible and
the relevant SDK/collection installed. The workspace root contains the three clones.
No stage automatically applies Terraform.

## Sequence

1. Offline render: `python pipeline.py render --workspace-root /mnt/nas`
2. Review cloud plan: `python pipeline.py plan-cluster --workspace-root /mnt/nas --var-file /private/aks.tfvars`.
3. Apply the reviewed Terraform configuration separately after explicit approval;
   use cluster outputs to prepare the separate node pool variables, then plan-pool.
4. After separately approved node-pool apply, use authorized Azure CLI login and
   fetch user (not admin) AKS credentials into a private kubeconfig. Run from a
   network that reaches the private API. Create an approved lab namespace,
   scoped RBAC and identify a reviewed container image digest.
5. Run check-app with --context atlas-lab --kubeconfig /private/kubeconfig
   --image "$APP_IMAGE" and --workspace-root /mnt/nas. Inspect results.
6. Run deploy-app only after approval with the same arguments and
   --confirm-context atlas-lab; the Ansible stage is followed by the read-only
   endpoint analyzer. Failure stops subsequent steps. Verify a real client probe
   independently; ready endpoints alone are not proof of connectivity.

The NetworkPolicy playbook is intentionally separate because it can affect ingress.
Review and apply only after verifying approved traffic.

## Offline testing

```bash
python -B -m unittest -v
```

The GitHub workflow runs only mocked Terraform and Python tests. It never deploys
cloud infrastructure or connects to a Kubernetes cluster. This is an operator-run
pipeline, not a credentialed continuous deployment workflow.

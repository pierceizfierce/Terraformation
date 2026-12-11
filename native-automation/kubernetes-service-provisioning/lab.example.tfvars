# Fictional example. Never run a real cloud or Kubernetes plan with these values.
connection = { kubeconfig_path = "tests/mock-context.yaml", context = "atlas-lab" }
app_label  = "web"
ports      = { service = 80, target = 8080 }
exposure   = { type = "ClusterIP" }
# Approved AKS private LB example: type = "LoadBalancer", platform = "aks", acknowledge = true, approved_sources = ["10.60.0.0/24"]

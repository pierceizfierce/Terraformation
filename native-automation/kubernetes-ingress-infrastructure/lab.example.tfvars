# Fictional example. Never run a real cloud or Kubernetes plan with these values.
connection                      = { kubeconfig_path = "tests/mock-context.yaml", context = "atlas-lab" }
ingress_class                   = "atlas-internal"
tls_secret_name                 = "atlas-web-tls"
hostname                        = "web.example.com"
acknowledge_controller_exposure = false

# Control plane only. Existing EKS service role and subnets across distinct AZs required. Configure access entries/admin break-glass, private API access and worker node group separately; review supported Kubernetes version before apply.
resource "aws_eks_cluster" "example" {
  count    = var.enable_lab ? 1 : 0
  name     = var.name
  role_arn = var.role_arn
  vpc_config {
    subnet_ids              = [var.subnet_a, var.subnet_b]
    endpoint_private_access = true
    endpoint_public_access  = false
  }
  enabled_cluster_log_types = ["api", "audit", "authenticator", "controllerManager", "scheduler"]
  access_config {
    authentication_mode                         = "API"
    bootstrap_cluster_creator_admin_permissions = false
  }
  tags = var.tags
}

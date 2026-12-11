# Existing EKS cluster, IAM role and private subnets with approved egress required. No remote_access block (SSH disabled by default). Review node AMI, IMDS and disk encryption via launch template for production.
resource "aws_eks_node_group" "example" {
  count           = var.enable_lab ? 1 : 0
  cluster_name    = var.cluster_name
  node_group_name = var.name
  node_role_arn   = var.node_role_arn
  subnet_ids      = [var.subnet_a, var.subnet_b]
  instance_types  = [var.instance_type]
  capacity_type   = "ON_DEMAND"
  scaling_config {
    desired_size = var.node_count
    min_size     = 1
    max_size     = 4
  }
  update_config { max_unavailable = 1 }
  tags = var.tags
}

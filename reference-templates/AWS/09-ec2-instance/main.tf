# Existing private subnet, approved security group, region-correct AMI and SSM profile required. No key pair or public IP; require a working private SSM management path.
resource "aws_instance" "example" {
  count                       = var.enable_lab ? 1 : 0
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [var.security_group_id]
  iam_instance_profile        = var.instance_profile
  associate_public_ip_address = false
  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }
  root_block_device {
    encrypted   = true
    volume_type = "gp3"
    volume_size = 20
  }
  tags = merge(var.tags, { Name = var.name })
}

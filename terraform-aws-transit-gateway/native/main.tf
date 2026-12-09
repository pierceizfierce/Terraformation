terraform {
  required_version = ">= 1.7.0, < 2.0.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.100.0"
    }
  }
}
provider "aws" {
  region = var.region
}
variable "region" {
  type    = string
  default = "us-east-1"
}
variable "enable_lab" {
  description = "Explicit opt-in for an authorized disposable lab; not an apply approval."
  type        = bool
  default     = false
}
variable "availability_zones" {
  type    = list(string)
  default = ["us-east-1a", "us-east-1b"]
  validation {
    condition     = length(var.availability_zones) == 2 && length(distinct(var.availability_zones)) == 2
    error_message = "Choose two distinct approved AZs."
  }
}
module "design" {
  source = "../modules/address-plan"
}
locals {
  networks = var.enable_lab ? module.design.networks : {}
  subnets  = var.enable_lab ? module.design.subnets : {}
  routes   = var.enable_lab ? module.design.routes : {}
}
resource "aws_vpc" "lab" {
  for_each             = local.networks
  cidr_block           = each.value
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags                 = { Name = "atlas-${each.key}" }
}
resource "aws_subnet" "lab" {
  for_each                = local.subnets
  vpc_id                  = aws_vpc.lab[each.value.vpc].id
  cidr_block              = each.value.cidr
  availability_zone       = var.availability_zones[each.value.az]
  map_public_ip_on_launch = false
  tags                    = { Name = "atlas-${each.key}" }
}
# Disable default associations/propagation; every path is explicit.
resource "aws_ec2_transit_gateway" "hub" {
  count                           = var.enable_lab ? 1 : 0
  description                     = "Atlas segmented lab"
  amazon_side_asn                 = 64512
  default_route_table_association = "disable"
  default_route_table_propagation = "disable"
  auto_accept_shared_attachments  = "disable"
  tags                            = { Name = "atlas-tgw" }
}
resource "aws_ec2_transit_gateway_vpc_attachment" "vpc" {
  for_each                                        = local.networks
  transit_gateway_id                              = aws_ec2_transit_gateway.hub[0].id
  vpc_id                                          = aws_vpc.lab[each.key].id
  subnet_ids                                      = [for k, s in local.subnets : aws_subnet.lab[k].id if s.vpc == each.key && s.kind == "attach"]
  transit_gateway_default_route_table_association = false
  transit_gateway_default_route_table_propagation = false
  tags                                            = { Name = "atlas-${each.key}" }
}
resource "aws_ec2_transit_gateway_route_table" "domain" {
  for_each           = local.networks
  transit_gateway_id = aws_ec2_transit_gateway.hub[0].id
  tags               = { Name = "atlas-${each.key}" }
}
resource "aws_ec2_transit_gateway_route_table_association" "domain" {
  for_each                       = local.networks
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.vpc[each.key].id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.domain[each.key].id
}
resource "aws_ec2_transit_gateway_route" "allowed" {
  for_each                       = local.routes
  destination_cidr_block         = each.value.destination
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.domain[each.value.from].id
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.vpc[each.value.to].id
}
# Each workload subnet routes only to its authorized remote domain(s).
resource "aws_route_table" "workload" {
  for_each = local.networks
  vpc_id   = aws_vpc.lab[each.key].id
  tags     = { Name = "atlas-${each.key}-workload" }
}
resource "aws_route_table_association" "workload" {
  for_each       = { for k, v in local.subnets : k => v if v.kind == "workload" }
  subnet_id      = aws_subnet.lab[each.key].id
  route_table_id = aws_route_table.workload[each.value.vpc].id
}
resource "aws_route" "allowed" {
  for_each               = local.routes
  route_table_id         = aws_route_table.workload[each.value.from].id
  destination_cidr_block = each.value.destination
  transit_gateway_id     = aws_ec2_transit_gateway.hub[0].id
  depends_on             = [aws_ec2_transit_gateway_vpc_attachment.vpc]
}
# Illustrative SG for a future shared HTTPS workload (no VM is deployed).
resource "aws_security_group" "shared_https" {
  count       = var.enable_lab ? 1 : 0
  name        = "atlas-shared-https"
  description = "Allow HTTPS only from approved spoke networks"
  vpc_id      = aws_vpc.lab["shared"].id
  ingress {
    protocol    = "tcp"
    from_port   = 443
    to_port     = 443
    cidr_blocks = [local.networks["prod"], local.networks["dev"]]
  }
  egress = []
}

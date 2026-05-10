#################################################################################
# VPC
# https://registry.terraform.io/providers/hashicorp/aws/6.44.0/docs/resources/vpc
#################################################################################
resource "aws_vpc" "vpc" {
  cidr_block                            = var.use_ipam_pool ? null : var.cidr_block
  
  ipv4_ipam_pool_id                     = var.ipv4_ipam_pool_id
  ipv4_netmask_length                   = var.ipv4_netmask_length
  ipv6_cidr_block_network_border_group  = var.ipv6_cidr_block_network_border_group
  assign_generated_ipv6_cidr_block      = var.enable_ipv6 && !var.use_ipam_pool ? true : null

  instance_tenancy                      = var.instance_tenancy
  enable_dns_support                    = var.enable_dns_support
  enable_dns_hostnames                  = var.enable_dns_hostnames
  enable_network_address_usage_metrics  = var.enable_network_address_usage_metrics
  
  tags = merge(var.tags, var.vpc_tags, {
    Name = "azodha-vpc-${var.environment}"
  })
}

#############################################################################################################
# VPC IPv4 CIDR Block Association
# https://registry.terraform.io/providers/hashicorp/aws/6.44.0/docs/resources/vpc_ipv4_cidr_block_association
##############################################################################################################
resource "aws_vpc_ipv4_cidr_block_association" "secondary_cidr" {
  for_each = toset(var.secondary_cidr_block)
  vpc_id     = aws_vpc.vpc.id
  cidr_block = each.value
}

#############################################################################################################
# Public Subnets
# https://registry.terraform.io/providers/hashicorp/aws/6.44.0/docs/resources/subnet
##############################################################################################################
resource "aws_subnet" "public_subnets" {
  for_each = {
    for subnet in var.public_subnets : 
    subnet.availability_zone => subnet
  }

  vpc_id                        = aws_vpc.vpc.id
  cidr_block                    = each.value.cidr_block
  availability_zone             = each.value.availability_zone

  assign_ipv6_address_on_creation = var.enable_ipv6 && !var.use_ipam_pool ? true : null

  tags = {
    Name = "azodha-public-subnet-${var.environment}"
  }
}
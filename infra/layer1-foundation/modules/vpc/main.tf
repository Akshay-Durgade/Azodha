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



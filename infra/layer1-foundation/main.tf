locals {
  config = yamldecode(file("${path.module}/environments/dev.yaml"))
}

module "vpc" {
  source                                = "./modules/vpc"
  environment                           = local.config.environment
  cidr_block                            = try(local.config.vpc.cidr_block, null)
  instance_tenancy                      = try(local.config.vpc.instance_tenancy, null)
  ipv4_ipam_pool_id                     = try(local.config.vpc.ipv4_ipam_pool_id, null)
  ipv4_netmask_length                   = try(local.config.vpc.ipv4_netmask_length, null)
  use_ipam_pool                         = try(local.config.vpc.use_ipam_pool, false)
  enable_ipv6                           = try(local.config.vpc.enable_ipv6, false)
  ipv6_cidr_block_network_border_group  = try(local.config.vpc.ipv6_cidr_block_network_border_group, null)
  enable_dns_support                    = try(local.config.vpc.enable_dns_support, true)
  enable_network_address_usage_metrics  = try(local.config.vpc.enable_network_address_usage_metrics, false)
  enable_dns_hostnames                  = try(local.config.vpc.enable_dns_hostnames, true)
  assign_generated_ipv6_cidr_block      = try(local.config.vpc.assign_generated_ipv6_cidr_block, false)
  secondary_cidr_block                  = try(local.config.vpc.secondary_cidr_block, [])

  tags                                  = try(local.config.tags, {})
}
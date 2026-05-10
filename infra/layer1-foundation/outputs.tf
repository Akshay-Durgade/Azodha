output "vpc_id" {
  value = module.vpc.vpc_id
}

output "vpc_arn" {
  value = module.vpc.vpc_arn
}

output "vpc_cidr_block" {
  value = module.vpc.vpc_cidr_block
}

output "vpc_ipv6_cidr_block" {
  value = try(module.vpc.ipv6_cidr_block, "No IPv6 CIDR Block configured")
}

output "vpc_owner_id" {
  value = try(module.vpc.vpc_owner_id, "No Owner ID configured")
}

output "secondary_cidr_block" {
  value = [for s in try(module.vpc.secondary_cidr_block, []) : s]
}
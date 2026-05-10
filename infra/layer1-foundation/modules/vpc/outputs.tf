output "vpc_id" {
  value = aws_vpc.vpc.id
}

output "vpc_arn" {
  value = aws_vpc.vpc.arn
}

output "vpc_cidr_block" {
  value = aws_vpc.vpc.cidr_block
}

output "vpc_ipv6_cidr_block" {
  value = try(aws_vpc.vpc.ipv6_cidr_block, "No IPv6 CIDR Block configured")
}

output "vpc_owner_id" {
  value = aws_vpc.vpc.owner_id
}

output "secondary_cidr_block" {
  value = [for s in aws_vpc_ipv4_cidr_block_association.secondary_cidr : s]
}
# AWS VPC Module

This Terraform module creates and manages an AWS Virtual Private Cloud (VPC) with configurable settings for IPv4/IPv6, DNS support, IPAM integration, and dynamic tagging.

## Example Usage

```hcl
module "vpc" {
  source      = "./modules/vpc"
  environment = "dev"
  cidr_block  = "10.0.0.0/16"
  
  enable_dns_support   = true
  enable_dns_hostnames = true
  
  vpc_tags = {
    NetworkType = "Shared"
  }
}
```

## Inputs / Variables

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| `environment` | Environment name to be appended in the resource name | `string` | n/a | **yes** |
| `cidr_block` | The CIDR block for the VPC. | `string` | `"10.0.0.0/16"` | no |
| `instance_tenancy` | The tenancy of instances launched in the VPC. | `string` | `"default"` | no |
| `use_ipam_pool` | Determines whether IPAM pool is used for CIDR allocation | `bool` | `false` | no |
| `ipv4_ipam_pool_id` | The ID of the IPAM pool to use for the VPC. *(Note: defined as bool in vars)* | `bool` | `null` | no |
| `ipv4_netmask_length` | The netmask length of the IPv4 CIDR block. | `number` | `null` | no |
| `enable_ipv6` | Requests an Amazon-provided IPv6 CIDR block with a /56 prefix length for the VPC. | `bool` | `false` | no |
| `ipv6_cidr_block_network_border_group` | The network border group for the IPv6 CIDR block. | `string` | `null` | no |
| `assign_generated_ipv6_cidr_block` | Assign generated IPv6 CIDR block to the VPC. | `bool` | `false` | no |
| `enable_dns_support` | Enable DNS support for the VPC. | `bool` | `true` | no |
| `enable_dns_hostnames` | Enable DNS hostnames for the VPC. | `bool` | `true` | no |
| `enable_network_address_usage_metrics` | Enable network address usage metrics for the VPC. | `bool` | `false` | no |
| `tags` | A map of general tags to assign to the VPC. | `map(string)` | `{}` | no |
| `vpc_tags` | Additional specific tags to assign to the VPC (merges with `tags`). | `map(string)` | `{}` | no |

## Validation & Rules
- If `use_ipam_pool` is `true`, the `cidr_block` is automatically forced to `null` to prevent conflicts.
- If `enable_ipv6` is `true` and `use_ipam_pool` is `false`, `assign_generated_ipv6_cidr_block` is evaluated to `true`.
- The Name tag is dynamically generated as `azodha-vpc-${var.environment}` but can be overridden by passing a `Name` key in `vpc_tags`.

## Outputs

| Name | Description |
|------|-------------|
| `vpc_id` | The ID of the VPC |
| `vpc_arn` | The ARN of the VPC |
| `vpc_cidr_block` | The primary IPv4 CIDR block of the VPC |
| `vpc_ipv6_cidr_block` | The primary IPv6 CIDR block (if configured) |
| `vpc_owner_id` | The ID of the AWS account that owns the VPC |

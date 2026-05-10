variable "cidr_block" {
  type        = string
  description = "The CIDR block for the VPC."
  default = "10.0.0.0/16"
}

variable "instance_tenancy" {
  type        = string
  description = "The tenancy of instances launched in the VPC."
  default = "default"
}

variable "ipv4_ipam_pool_id" {
  type        = bool
  description = "The ID of the IPAM pool to use for the VPC."
  default = null
}

variable "ipv4_netmask_length" {
  type        = number
  description = "The netmask length of the IPv4 CIDR block."
  default = null
}

variable "use_ipam_pool" {
  description = "Determines whether IPAM pool is used for CIDR allocation"
  type        = bool
  default     = false
}

variable "enable_ipv6" {
  description = "Requests an Amazon-provided IPv6 CIDR block with a /56 prefix length for the VPC. You cannot specify the range of IP addresses, or the size of the CIDR block"
  type        = bool
  default     = false
}

variable "ipv6_cidr_block_network_border_group" {
  type        = string
  description = "The network border group for the IPv6 CIDR block."
  default = null
}

variable "enable_dns_support" {
  type = bool
  description = "Enable DNS support for the VPC."
  default = true
}

variable "enable_network_address_usage_metrics" {
  type = bool
  description = "Enable network address usage metrics for the VPC."
  default = false
}

variable "enable_dns_hostnames" {
  type = bool
  description = "Enable DNS hostnames for the VPC."
  default = true
}

variable "assign_generated_ipv6_cidr_block" {
  type = bool
  description = "Assign generated IPv6 CIDR block to the VPC."
  default = false
}

variable "environment" {
  type        = string
  description = "Environment name to be appended in the resource name"
}

variable "tags" {
  description = "A map of tags to assign to the VPC."
  type        = map(string)
  default = {}
}

variable "vpc_tags" {
  description = "Additional tags to assign to the VPC."
  type        = map(string)
  default = {}
}

######################################
# VPC secondary CIDR blocks
######################################

variable "vpc_id" {
  type = string
  description = "The ID of the VPC."
  default = null
}

variable "secondary_cidr_block" {
  type = list(string)
  description = "The secondary CIDR block for the VPC."
  default = ["172.20.0.0/16"]
}
######################################
# Public Subnetss
######################################
variable "public_subnets" {
  type = list(string)
  description = "The public subnets for the VPC."
  default = ["172.20.0.0/16"]
}

variable "public_subnet_assign_ipv6_address_on_creation" {
  type = bool
  description = "Assign IPv6 address on creation for the public subnets."
  default = false
}
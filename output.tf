output "vpc_id" {
  description = "The ID of the VPC"
  value       = module.vpc.vpc_id

}

output "vpc_arn" {
  description = "The ARN of the VPC"
  value       = module.vpc.vpc_arn
}

output "secondary_cidr_block_association_id" {
  description = "The IDs of the secondary CIDR block associations"
  value       = [for p in sort(keys(var.secondary_vpc_cidr_blocks)) : module.vpc_cidr_block_association[p].association_id]
}

output "public_subnet_id" {
  description = "Map of public subnet IDs"
  value       = { for p in sort(keys(var.public_subnet_map)) : p => module.public_subnet[p].subnet_id }
}


output "public_subnet_arn" {
  description = "List of public subnet ARNs"
  value       = [for p in sort(keys(var.public_subnet_map)) : module.public_subnet[p].subnet_arn]

}

output "private_subnet_id" {
  description = "List of private subnet IDs"
  value       = { for p in sort(keys(var.private_subnet_map)) : p => module.private_subnet[p].subnet_id }
}

output "private_subnet_arn" {
  description = "List of private subnet ARNs"
  value       = [for p in sort(keys(var.private_subnet_map)) : module.private_subnet[p].subnet_arn]

}

output "igw_id" {
  description = "The ID of the Internet Gateway"
  value       = module.internet_gateway.igw_id
}

output "igw_arn" {
  description = "The ARN of the Internet Gateway"
  value       = module.internet_gateway.igw_arn
}

output "nat_gateway_id" {
  description = "Map of NAT Gateway IDs"
  value       = module.nat_gateway.nat_gateway_id

}

output "nat_gateway_public_ip" {
  description = "Map of NAT Gateway ARNs"
  value       = module.nat_gateway.nat_gateway_public_ip

}

output "public_network_acl_id" {
  description = "The ID of the public network ACL"
  value       = module.public_network_acl.network_acl_id

}

output "private_network_acl_id" {
  description = "The ID of the private network ACL"
  value       = module.private_network_acl.network_acl_id

}




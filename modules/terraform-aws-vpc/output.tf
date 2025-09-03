output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.main.id
  
}

output "vpc_arn" {
  description = "The ARN of the VPC"
  value       = aws_vpc.main.arn
}

output "vpc_cidr_block" {
  description = "The CIDR block of the VPC"
  value       = aws_vpc.main.cidr_block
  
}

output "vpc_default_route_table_id" {
  description = "The ID of the VPC's default route table"
  value       = aws_vpc.main.default_route_table_id
  
}

output "vpc_main_route_table_id" {
  description = "The ID of the VPC's main route table"
  value       = aws_vpc.main.main_route_table_id
  
}

output "vpc_default_security_group_id" {
  description = "The ID of the VPC's default security group"
  value       = aws_vpc.main.default_security_group_id
  
}

output "vpc_dhcp_options_id" {
  description = "The ID of the DHCP options set associated with the VPC"
  value       = aws_vpc.main.dhcp_options_id
  
}


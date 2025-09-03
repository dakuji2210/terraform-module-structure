output "association_id" {
  description = "The ID of the VPC CIDR block association"
  value       = aws_vpc_ipv4_cidr_block_association.secondary_cidr.id
  
}
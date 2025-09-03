output "nat_gateway_id" {
  description = "Map of NAT Gateway IDs"
  value       = aws_nat_gateway.main.id
  
}

output "nat_gateway_public_ip" {
    description = "Map of NAT Gateway public IPs"
    value       = aws_eip.nat.public_ip
  
}
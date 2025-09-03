output "subnet_id" {
  description = "Map of subnet IDs"
  value       = aws_subnet.main.id
  
}

output "subnet_arn" {
  description = "The ARN of the subnet"
  value       = aws_subnet.main.arn
  
}
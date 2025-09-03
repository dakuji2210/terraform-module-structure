resource "aws_eip" "nat" {
    tags = var.eip_tags
  
}

resource "aws_nat_gateway" "main" {
    allocation_id = aws_eip.nat.id
    subnet_id     = var.subnet_id
    tags          = var.nat_gateway_tags
  
}
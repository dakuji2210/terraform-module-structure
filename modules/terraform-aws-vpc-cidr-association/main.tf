resource "aws_vpc_ipv4_cidr_block_association" "secondary_cidr" {
    vpc_id     = var.vpc_id
    cidr_block = var.cidr_block
  
}


variable "subnet_id" {
  description = "The ID of the subnet to associate with the route table."
  type        = string
  
}

variable "nat_gateway_tags" {
    description = "A map of tags to assign to the NAT Gateway."
    type        = map(string)
    default     = {
        name = "nat-gateway"
    }
  
}

variable "eip_tags" {
    description = "A map of tags to assign to the Elastic IP."
    type        = map(string)
    default     = {
        name = "nat-eip"
    }
  
}
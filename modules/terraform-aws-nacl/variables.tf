variable "vpc_id" {
  description = "The ID of the VPC to associate the CIDR block with."
  type        = string
  
}

variable "subnet_ids" {
  description = "A list of subnet IDs to associate with the network ACL."
  type        = list(string)
  
}

variable "ingress_rules" {
    description = "A list of ingress rules to apply to the network ACL."
    type        = list(object({
        rule_number = number
        protocol    = string
        rule_action      = string
        cidr_block  = string
        from_port   = number
        to_port     = number
    }))
    
  
}

variable "egress_rules" {
    description = "A list of egress rules to apply to the network ACL."
    type        = list(object({
        rule_number = number
        protocol    = string
        rule_action      = string
        cidr_block  = string
        from_port   = number
        to_port     = number
    }))
  
}

variable "tags" {
    description = "A list of subnet IDs to associate with the network ACL."
    type        = map(string)
  
}
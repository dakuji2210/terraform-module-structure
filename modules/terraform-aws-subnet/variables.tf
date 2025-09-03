variable "subnet_cidr" {
  description = "The CIDR block for the subnet."
  type        = string
  default = "10.0.1.0/24"

}

variable "availability_zone" {
  description = "The availability zone for the subnet."
  type        = string
  default     = "eu-central-1a"
  
}

variable "subnet_name" {
  description = "The name of the subnet."
  type        = string
  default     = "my-subnet"
  
}

variable "map_public_ip_on_launch" {
    description = "Whether to assign a public IP address to instances launched in this subnet."
    type        = bool
    default     = true
  
}

variable "vpc_id" {
  description = "The ID of the VPC to create the subnet in."
  type        = string
  
}

variable "subnet_tags" {
  description = "A map of tags to assign to the subnet."
    type        = map(string)
    default = {
      Name = "subnet"
    }
  
}
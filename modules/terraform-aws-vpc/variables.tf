variable "vpc_cidr_block" {
    description = "The CIDR block for the VPC"
    type        = string
  
}

variable "instance_tenancy" {
  description = "A tenancy option for instances launched into the VPC."
    type        = string
    default     = "default"
}

variable "enable_dns_support" {
  description = "A boolean flag to enable/disable DNS support in the VPC."
    type        = bool
    default     = true
}   

variable "enable_dns_hostnames" {
  description = "A boolean flag to enable/disable DNS hostnames in the VPC."
    type        = bool
    default     = true
  
}

variable "region" {
  description = "The AWS region to create the VPC in."
    type        = string
    default     = "eu-central-1"    
  
}

variable "vpc_tags" {
  description = "A map of tags to assign to the VPC."
    type        = map(string)
    default = {
      Name = "vpc"
    }
  
}
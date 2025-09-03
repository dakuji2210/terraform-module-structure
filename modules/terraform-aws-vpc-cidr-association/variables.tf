variable "vpc_id" {
  description = "The ID of the VPC to associate the CIDR block with."
  type        = string
  default = " "
  
}

variable "cidr_block" {
  description = "The secondary IPv4 CIDR block to associate with the VPC."
  type        = string

}
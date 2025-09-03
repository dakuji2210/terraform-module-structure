variable "vpc_id" {
  description = "The ID of the VPC to associate the CIDR block with."
  type        = string

}
variable "igw_tags" {
  description = "A map of tags to assign to the internet gateway."
  type        = map(string)
  default     = {
      Name = "main-igw"
    }
  
}
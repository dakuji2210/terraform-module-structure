############################ REGION ####################

variable "region" {
  description = "The AWS region to create the VPC in."
  type        = string
  default     = "us-east-1"
}
############################ ENVIRONMENT#################
variable "env" {
  description = "Environment of the application."
  type        = string
  default     = "dev"
}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "vpc_name" {
  description = "Name of the VPC."
  type        = string
  default     = "myvpc"
}

variable "app_code" {
  description = "Name of the app."
  type        = string
  default     = "aaa"
}

variable "opco" {
  description = "Name of the VPC."
  type        = string
  default     = "telemet"
}

variable "instance_tenancy" {
  description = "Tenancy option for instances launched into the VPC."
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

variable "tags" {
  description = "A map of tags to assign to the VPC."
  type        = map(string)
  default = {
    Name = "my-vpc"
  }
}

variable "secondary_vpc_cidr_blocks" {
  description = "A map of IPv4 CIDR blocks to associate with the VPC"
  type        = map(string)
}

variable "public_subnet_map" {
  description = "Map of public subnets and their CIDRs, Regions"
  type = map(
    object({
      zone = string
      cidr = string
    })
  )

  default = {
    "default" = {
      zone = null
      cidr = null
    }
  }
}

variable "private_subnet_map" {
  description = "Map of public subnets and their CIDRs, Regions"
  type = map(
    object({
      zone = string
      cidr = string
    })
  )

  default = {
    "default" = {
      zone = null
      cidr = null
    }
  }
}

variable "map_public_ip_on_launch" {
  description = "Whether instances launched in this subnet receive a public IP address"
  type        = bool
  default     = false
}

// Route table variables

variable "private_route_table_map" {
  description = "Map of private routes with multiple routes within each table"
  type = map(object({
    routes = list(object({
      cidr_block                = string
      carrier_gateway_id        = optional(string)
      core_network_arn          = optional(string)
      egress_only_gateway_id    = optional(string)
      gateway_id                = optional(string)
      local_gateway_id          = optional(string)
      nat_gateway_id            = optional(string)
      network_interface_id      = optional(string)
      transit_gateway_id        = optional(string)
      vpc_endpoint_id           = optional(string)
      vpc_peering_connection_id = optional(string)
    }))
  }))
}

variable "public_route_table_map" {
  description = "Map of private routes with multiple routes within each table"
  type = map(object({
    routes = list(object({
      cidr_block                = string
      carrier_gateway_id        = optional(string)
      core_network_arn          = optional(string)
      egress_only_gateway_id    = optional(string)
      gateway_id                = optional(string)
      local_gateway_id          = optional(string)
      nat_gateway_id            = optional(string)
      network_interface_id      = optional(string)
      transit_gateway_id        = optional(string)
      vpc_endpoint_id           = optional(string)
      vpc_peering_connection_id = optional(string)
    }))
  }))
}

// NACL variables

variable "nacl_rules" {
  description = "Network ACL rules for public and private subnets"
  type = map(object({
    ingress = list(object({
      rule_number = number
      protocol    = string
      rule_action      = string
      cidr_block  = string
      from_port   = number
      to_port     = number
    }))

    egress = list(object({
      rule_number = number
      protocol    = string
      rule_action      = string
      cidr_block  = string
      from_port   = number
      to_port     = number
    }))
  }))
}

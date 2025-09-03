variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
}

variable "routes" {
  description = "List of routes"
  type = list(object({
    cidr_block                = string
    carrier_gateway_id        = optional(string)
    core_network_arn          = optional(string)
    egress_only_gateway_id    = optional(string)
    gateway_id                = optional(string)
    local_gateway_id          = optional(string)
    network_interface_id      = optional(string)
    transit_gateway_id        = optional(string)
    vpc_endpoint_id           = optional(string)
    vpc_peering_connection_id = optional(string)
  }))
}

variable "route_table_tags" {
  description = "Tags for the route table"
  type        = map(string)
}
resource "aws_route_table" "main" {
  vpc_id = var.vpc_id

  dynamic "route" {
    for_each = [for r in var.routes : r if r.cidr_block != null && (
      r.carrier_gateway_id != null ||
      r.core_network_arn != null ||
      r.egress_only_gateway_id != null ||
      r.gateway_id != null ||
      r.local_gateway_id != null ||
      r.network_interface_id != null ||
      r.transit_gateway_id != null ||
      r.vpc_endpoint_id != null ||
      r.vpc_peering_connection_id != null
    )]

    content {
      cidr_block                = route.value.cidr_block
      carrier_gateway_id        = route.value.carrier_gateway_id
      core_network_arn          = route.value.core_network_arn
      egress_only_gateway_id    = route.value.egress_only_gateway_id
      gateway_id                = route.value.gateway_id
      local_gateway_id          = route.value.local_gateway_id
      network_interface_id      = route.value.network_interface_id
      transit_gateway_id        = route.value.transit_gateway_id
      vpc_endpoint_id           = route.value.vpc_endpoint_id
      vpc_peering_connection_id = route.value.vpc_peering_connection_id
    }
  }

  tags = var.route_table_tags
}
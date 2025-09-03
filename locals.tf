# Defining route tables for private and public route tables
locals {
  private_route_table_map = {
    for key, routes_set in var.private_route_table_map :
    key => {
      routes = [
        for route in routes_set.routes : {
          cidr_block                = route.cidr_block
          carrier_gateway_id        = route.carrier_gateway_id != "" ? route.carrier_gateway_id : null
          core_network_arn          = route.core_network_arn != "" ? route.core_network_arn : null
          egress_only_gateway_id    = route.egress_only_gateway_id != "" ? route.egress_only_gateway_id : null
          gateway_id                = route.gateway_id != "" ? route.gateway_id : null
          local_gateway_id          = route.local_gateway_id != "" ? route.local_gateway_id : null
          nat_gateway_id            = route.nat_gateway_id != "" ? route.nat_gateway_id : null
          network_interface_id      = route.network_interface_id != "" ? route.network_interface_id : null
          transit_gateway_id        = route.transit_gateway_id != "" ? route.transit_gateway_id : null
          vpc_endpoint_id           = route.vpc_endpoint_id != "" ? route.vpc_endpoint_id : null
          vpc_peering_connection_id = route.vpc_peering_connection_id != "" ? route.vpc_peering_connection_id : null
        }
      ]
    }
  }

  public_route_table_map = {
    for key, routes_set in var.public_route_table_map :
    key => {
      routes = [
        for route in routes_set.routes : {
          cidr_block                = route.cidr_block
          carrier_gateway_id        = route.carrier_gateway_id != "" ? route.carrier_gateway_id : null
          core_network_arn          = route.core_network_arn != "" ? route.core_network_arn : null
          egress_only_gateway_id    = route.egress_only_gateway_id != "" ? route.egress_only_gateway_id : null
          gateway_id                = route.gateway_id != "" ? route.gateway_id : null
          local_gateway_id          = route.local_gateway_id != "" ? route.local_gateway_id : null
          nat_gateway_id            = route.nat_gateway_id != "" ? route.nat_gateway_id : null
          network_interface_id      = route.network_interface_id != "" ? route.network_interface_id : null
          transit_gateway_id        = route.transit_gateway_id != "" ? route.transit_gateway_id : null
          vpc_endpoint_id           = route.vpc_endpoint_id != "" ? route.vpc_endpoint_id : null
          vpc_peering_connection_id = route.vpc_peering_connection_id != "" ? route.vpc_peering_connection_id : null
        }
      ]
    }
  }
} 
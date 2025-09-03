########################################
# VPC creation
########################################
module "vpc" {
  source = "./modules/terraform-aws-vpc"

  vpc_cidr_block       = var.vpc_cidr_block
  instance_tenancy     = var.instance_tenancy
  enable_dns_support   = var.enable_dns_support
  enable_dns_hostnames = var.enable_dns_hostnames

  vpc_tags = merge(var.tags, {
    Name = "${var.vpc_name}-${var.opco}-${var.env}"
  })
}

########################################
# Associate secondary CIDR blocks
########################################
module "vpc_cidr_block_association" {
  source = "./modules/terraform-aws-vpc-cidr-association"

  for_each   = var.secondary_vpc_cidr_blocks
  vpc_id     = module.vpc.vpc_id
  cidr_block = each.value

  depends_on = [module.vpc]
}

########################################
# Private Subnets
########################################
module "private_subnet" {
  source = "./modules/terraform-aws-subnet"

  for_each                = var.private_subnet_map
  vpc_id                  = module.vpc.vpc_id
  subnet_cidr             = each.value.cidr
  availability_zone       = each.value.zone
  map_public_ip_on_launch = false

  subnet_tags = merge(var.tags, {
    Name = "${var.app_code}_${each.key}-${var.opco}-${var.env}"
  })

  depends_on = [module.vpc_cidr_block_association]
}

########################################
# Public Subnets
########################################
module "public_subnet" {
  source = "./modules/terraform-aws-subnet"

  for_each                = var.public_subnet_map
  vpc_id                  = module.vpc.vpc_id
  subnet_cidr             = each.value.cidr
  availability_zone       = each.value.zone
  map_public_ip_on_launch = true

  subnet_tags = merge(var.tags, {
    Name = "${var.app_code}_${each.key}-${var.opco}-${var.env}"
  })

  depends_on = [module.vpc_cidr_block_association]
}

########################################
# Internet Gateway
########################################
module "internet_gateway" {
  source = "./modules/terraform-aws-internet-gateway"

  vpc_id = module.vpc.vpc_id
  igw_tags = merge(var.tags, {
    Name = "${var.vpc_name}-igw01-${var.opco}-${var.env}"
  })

  depends_on = [module.vpc]
}

########################################
# NAT Gateway
########################################
module "nat_gateway" {
  source = "./modules/terraform-aws-nat-gateway"

  subnet_id = module.public_subnet[sort(keys(module.public_subnet))[0]].subnet_id

  nat_gateway_tags = merge(var.tags, {
    Name = "${var.vpc_name}-natgw01-${var.opco}-${var.env}"
  })

  eip_tags = {
    Name = "${var.app_code}-nat-ip-${var.opco}-${var.env}"
  }

  depends_on = [module.public_subnet]
}

########################################
# Private Route Table
########################################
module "private_route_table" {
  source = "./modules/terraform-aws-route-table"

  for_each = var.private_route_table_map
  vpc_id   = module.vpc.vpc_id
  routes   = each.value.routes

  route_table_tags = merge(var.tags, {
    Name = "rt-${var.app_code}_${each.key}-${var.opco}-${var.env}"
  })

  depends_on = [module.nat_gateway, module.private_subnet]
}

########################################
# Associate Private Route Tables
########################################
module "aws_route_table_private_association" {
  source = "./modules/terraform-aws-route-table-association"

  for_each       = var.private_subnet_map
  subnet_id      = module.private_subnet[each.key].subnet_id
  route_table_id = module.private_route_table[split("_", each.key)[0]].route_table_id

  depends_on = [module.private_route_table]
}

########################################
# Public Route Table
########################################
module "public_route_table" {
  source = "./modules/terraform-aws-route-table"

  for_each = local.public_route_table_map
  vpc_id   = module.vpc.vpc_id
  routes   = each.value.routes

  route_table_tags = merge(var.tags, {
    Name = "rt-${var.app_code}_${each.key}-${var.opco}-${var.env}"
  })

  depends_on = [module.internet_gateway, module.public_subnet]
}

########################################
# Associate Public Route Tables
########################################
module "aws_route_table_public_association" {
  source = "./modules/terraform-aws-route-table-association"

  for_each       = var.public_subnet_map
  subnet_id      = module.public_subnet[each.key].subnet_id
  route_table_id = module.public_route_table[split("_", each.key)[0]].route_table_id

  depends_on = [module.public_route_table]
}

# Associate private NACL to private subnets
module "private_network_acl" {
  source        = "./modules/terraform-aws-nacl"
  vpc_id        = module.vpc.vpc_id
  subnet_ids    = [for p in sort(keys(var.private_subnet_map)) : module.private_subnet[p].subnet_id]
  ingress_rules = var.nacl_rules.private.ingress
  egress_rules  = var.nacl_rules.private.egress
  tags = merge(var.tags, {
    Name = "${var.vpc_name}-privnacl-${var.opco}-${var.env}"
  })
}

# Associate public NACL to public subnets
module "public_network_acl" {
  source        = "./modules/terraform-aws-nacl"
  vpc_id        = module.vpc.vpc_id
  subnet_ids    = [for p in sort(keys(var.public_subnet_map)) : module.public_subnet[p].subnet_id]
  ingress_rules = var.nacl_rules.public.ingress
  egress_rules  = var.nacl_rules.public.egress
  tags = merge(var.tags, {
    Name = "${var.vpc_name}-pubnacl-${var.opco}-${var.env}"
  })
}

data "aws_route_tables" "workload_route_tables" {
  filter {
    name   = "tag:Name"
    values = ["${var.app_code}-workload-${var.opco}*"]
  }
}

data "aws_route_tables" "private_route_tables" {
  filter {
    name   = "tag:Name"
    values = ["${var.app_code}-private-${var.opco}*"]
  }
}

resource "aws_vpc_endpoint" "s3_endpoint" {
  vpc_id            = module.vpc.vpc_id
  service_name      = "com.amazonaws.us-east-1.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids = concat(
    data.aws_route_tables.workload_route_tables.ids,
    data.aws_route_tables.private_route_tables.ids
  )
  tags = merge(var.tags, {
    Name = "s3-gateway-endpoints-${var.app_code}-${var.opco}-${var.env}"
  })
}

resource "aws_vpc_endpoint" "dynamodb_endpoint" {
  vpc_id            = module.vpc.vpc_id
  service_name      = "com.amazonaws.us-east-1.dynamodb"
  vpc_endpoint_type = "Gateway"
  route_table_ids = concat(
    data.aws_route_tables.workload_route_tables.ids,
    data.aws_route_tables.private_route_tables.ids
  )
  tags = merge(var.tags, {
    Name = "DynamoDB-gateway-endpoints-${var.app_code}-${var.opco}-${var.env}"
  })
} 
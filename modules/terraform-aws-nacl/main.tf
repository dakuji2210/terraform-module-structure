resource "aws_network_acl" "main" {
    vpc_id = var.vpc_id
    subnet_ids = var.subnet_ids
    tags   = var.tags
  
}

resource "aws_network_acl_rule" "ingress" {
    for_each = { for rule in var.ingress_rules : rule.rule_number => rule }
    network_acl_id = aws_network_acl.main.id
    rule_number    = each.value.rule_number
    protocol       = each.value.protocol
    rule_action    = each.value.rule_action
    from_port      = each.value.from_port
    to_port        = each.value.to_port
    cidr_block     = each.value.cidr_block
    egress = false
  
}

resource "aws_network_acl_rule" "egress" {
    for_each = { for rule in var.egress_rules : rule.rule_number => rule }
    network_acl_id = aws_network_acl.main.id
    rule_number    = each.value.rule_number
    protocol       = each.value.protocol
    rule_action    = each.value.rule_action
    from_port      = each.value.from_port
    to_port        = each.value.to_port
    cidr_block     = each.value.cidr_block
    egress = true
  
}

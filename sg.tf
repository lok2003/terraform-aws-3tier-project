resource "aws_security_group" "sg_tf" {
  vpc_id = aws_vpc.my_vpc.id
  name   = var.sg.name
  tags = {
    Name = var.sg.name
  }
}

resource "aws_vpc_security_group_ingress_rule" "inbound" {
  count             = length(var.ingress_rule)
  from_port         = var.ingress_rule[count.index].from_port
  to_port           = var.ingress_rule[count.index].to_port
  ip_protocol       = var.ingress_rule[count.index].ip_protocol
  cidr_ipv4         = var.ingress_rule[count.index].cidr_ipv4
  security_group_id = aws_security_group.sg_tf.id
  tags = {
    Name = var.ingress_rule[count.index].name
  }
}

resource "aws_vpc_security_group_egress_rule" "outbound" {
  from_port         = -1
  to_port           = -1
  ip_protocol       = "-1"
  cidr_ipv4         = "0.0.0.0/0"
  security_group_id = aws_security_group.sg_tf.id
  tags = {
    Name = "Outbound Rule"
  }
}
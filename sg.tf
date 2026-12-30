resource "aws_security_group" "github" {
  name = "${local.common_name}-github"
  tags = merge(
    local.common_tags,
    {
        Name = "${local.common_name}-github"
    }
  )
}

resource "aws_vpc_security_group_egress_rule" "github" {
  security_group_id = aws_security_group.github.id
  cidr_ipv4 = "0.0.0.0/0"
  ip_protocol = "-1"
}

resource "aws_vpc_security_group_ingress_rule" "github" {
  security_group_id = aws_security_group.github.id
  cidr_ipv4 = "0.0.0.0/0"
  ip_protocol = "-1"
}


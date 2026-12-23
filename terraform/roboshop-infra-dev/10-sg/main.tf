module "bastion" {
  source = "../../module-sg"
#   source = "git::https://github.com/bv555222/module-terraform-aws-security_group.git?ref=main" fetching all repos
  project = var.project
  env = var.env
  sg_name = var.sg_name
  sg_description = var.sg_description
  vpc_id = local.vpc_id
}

module "backend_alb" {
  source = "../../module-sg"
  project = var.project
  env = var.env
  sg_name = var.alb_sg_name
  sg_description = var.alb_sg_description
  vpc_id = local.vpc_id
}

module "vpn" {
  source = "../../module-sg"
  project = var.project
  env = var.env
  sg_name = var.vpn_sg_name
  sg_description = var.vpn_sg_description
  vpc_id = local.vpc_id
}
#bastion accepting  request from public 
resource "aws_security_group_rule" "bastion_inbound" {
  type = "ingress"
  from_port = 22
  to_port = 22
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
  security_group_id = module.bastion.sg_id
}

resource "aws_security_group_rule" "backend_alb_inbound" {
  type = "ingress"
  from_port = 80
  to_port = 80
  protocol = "tcp"
  security_group_id = module.backend_alb.sg_id
  source_security_group_id = module.bastion.sg_id
}
# VPN ports 22, 443. 1194, 943
resource "aws_security_group_rule" "vpn_https" {
  type = "ingress"
  from_port = 443
  to_port = 443
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
  security_group_id = module.vpn.sg_id
}

resource "aws_security_group_rule" "vpn_ssh" {
  type = "ingress"
  from_port = 22
  to_port = 22
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
  security_group_id = module.vpn.sg_id
}

resource "aws_security_group_rule" "vpn_1194" {
  type = "ingress"
  from_port = 1194
  to_port = 1194
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
  security_group_id = module.vpn.sg_id
}

resource "aws_security_group_rule" "vpn_943" {
  type = "ingress"
  from_port = 943
  to_port = 943
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
  security_group_id = module.vpn.sg_id
}
#To allow connection from vpn to backend alb
resource "aws_security_group_rule" "backend_alb_vpn"{
  type = "ingress"
  from_port = 80
  to_port = 80
  protocol = "tcp"
  source_security_group_id = module.vpn.sg_id
  security_group_id = module.backend_alb.sg_id
}
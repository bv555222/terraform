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

module "mongodb" {
  source = "../../module-sg"
  project = var.project
  env = var.env
  sg_name = "mongodb"
  sg_description = "Security group for MongoDB"
  vpc_id = local.vpc_id
}

module "redis" {
  source = "../../module-sg"
  project = var.project
  env = var.env
  sg_name = "redis"
  sg_description = "Security group for Redis"
  vpc_id = local.vpc_id
}

module "mysql" {
  source = "../../module-sg"
  project = var.project
  env = var.env
  sg_name = "mysql"
  sg_description = "Security group for MySQL"
  vpc_id = local.vpc_id
}
module "rabbitmq" {
  source = "../../module-sg"
  project = var.project
  env = var.env
  sg_name = "rabbitmq"
  sg_description = "Security group for RabbitMQ"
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

  resource "aws_security_group_rule" "mongodb_inbound"{
    count = length(var.mongodb_ports_vpn)
    type = "ingress"
    from_port = var.mongodb_ports_vpn[count.index]
    to_port = var.mongodb_ports_vpn[count.index]  
    protocol = "tcp"
    source_security_group_id = module.vpn.sg_id
    security_group_id = module.mongodb.sg_id
  }

  resource "aws_security_group_rule" "redis_inbound"{
    count = length(var.redis_ports_vpn)
    type = "ingress"
    from_port = var.redis_ports_vpn[count.index]
    to_port = var.redis_ports_vpn[count.index]  
    protocol = "tcp"
    source_security_group_id = module.vpn.sg_id
    security_group_id = module.redis.sg_id
  }
  resource "aws_security_group_rule" "mysql_inbound"{
    count = length(var.mysql_ports_vpn)
    type = "ingress"
    from_port = var.mysql_ports_vpn[count.index]
    to_port = var.mysql_ports_vpn[count.index]  
    protocol = "tcp"
    source_security_group_id = module.vpn.sg_id
    security_group_id = module.mysql.sg_id
  }
  resource "aws_security_group_rule" "rabbitmq_inbound"{
    count = length(var.rabbitmq_ports_vpn)
    type = "ingress"
    from_port = var.rabbitmq_ports_vpn[count.index]
    to_port = var.rabbitmq_ports_vpn[count.index]  
    protocol = "tcp"
    source_security_group_id = module.vpn.sg_id
    security_group_id = module.rabbitmq.sg_id
  } 
module "bastion" {
  source = "../../module-sg"
#   source = "git::https://github.com/bv555222/module-terraform-aws-security_group.git?ref=main" fetching all repos
  project = var.project
  env = var.env
  sg_name = var.sg_name
  sg_description = var.sg_description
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
module "bastion" {
  source = "../../module-sg"
#   source = "git::https://github.com/bv555222/module-terraform-aws-security_group.git?ref=main" fetching all repos
  project = var.project
  env = var.env
  sg_name = var.sg_name
  sg_description = var.sg_description
  vpc_id = local.vpc_id
}
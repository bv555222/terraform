module "vpc" {
  source = "git::https://github.com/bv555222/module-terraform-aws-vpc.git?ref=main"
  env = var.env
  project = var.project
  vpc_cidr = var.vpc_cidr
  public_subnet_cidr = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr   
  database_subnet_cidr = var.database_subnet_cidr

  is_peering_required = true
}

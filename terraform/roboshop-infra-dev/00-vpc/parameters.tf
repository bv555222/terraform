resource "aws_ssm_parameter" "vpc_id" {
  name = "/${var.project}/${var.env}/vpc_id"
  type="String"
  value = module.vpc.vpc_id
}

resource "aws_ssm_parameter" "public_subnet_id" {
  name  = "/${var.project}/${var.env}/public_subnet_id"
  type  = "StringList"
  value = join(",", module.vpc.public_subnet_id) #Turns ["subnet-1", "subnet-2"] into "subnet-1,subnet-2"
}

resource "aws_ssm_parameter" "private_subnet_id" {
  name  = "/${var.project}/${var.env}/private_subnet_id"
  type  = "StringList"
  value = join(",", module.vpc.private_subnet_id) #Turns ["subnet-1", "subnet-2"] into "subnet-1,subnet-2"
}

resource "aws_ssm_parameter" "database_subnet_id" {
  name  = "/${var.project}/${var.env}/database_subnet_id"
  type  = "StringList"
  value = join(",", module.vpc.database_subnet_id) #Turns ["subnet-1", "subnet-2"] into "subnet-1,subnet-2"
}
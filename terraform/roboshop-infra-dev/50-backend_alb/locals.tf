locals{
    vpc_id = data.aws_ssm_parameter.vpc_id.value
    private_subnet_id = split(",", data.aws_ssm_parameter.private_subnet_id.value)
    bastion_sg_id = data.aws_ssm_parameter.bastion_sg_id.value
    backend_alb_sg_id = data.aws_ssm_parameter.backend_alb_sg_id.value  


    common_tags = {
    Project  = var.project
    Environment = var.env
    Terraform = true
  } 
}
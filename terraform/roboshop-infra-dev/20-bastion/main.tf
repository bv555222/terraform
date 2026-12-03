resource "aws_instance" "bastion" {
    ami = local.ami_id
    instance_type = var.bastion_instance_type
    vpc_security_group_ids = [local.bastion_sg_id]
    subnet_id = local.public_subnet_id
}
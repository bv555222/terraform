resource "aws_instance" "bastion" {
    ami = "ami-0055977a6e828a4f4"
    instance_type = var.bastion_instance_type
    vpc_security_group_ids = [local.bastion_sg_id]
    subnet_id = local.public_subnet_id

    tags = merge(
        local.common_tags,
        {
            Name = "${var.project}-${var.env}-bastion"
        }
    )
}
resource "aws_security_group" "main" {
    name        = "${var.project}-${var.env}-sg"
    description = "Security group for ${var.project} in ${var.env} environment"
    vpc_id      = local.vpc_id
    
    tags = merge(
        var.sg_tags,
        local.common_tags,
        {
        Name = "${var.project}-${var.env}-sg"
        }
    )
}
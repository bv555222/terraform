module "backend_alb" {
  # source = "terraform-aws-modules/alb/aws"
  source = "https://github.com/terraform-aws-modules/terraform-aws-alb/archive/refs/tags/v9.16.0.zip//terraform-aws-alb-9.16.0"
  internal = true
  name    = "${var.project}-${var.env}-backend-alb" #roboshop-dev-backend-alb
  vpc_id  = local.vpc_id
  subnets = local.private_subnet_id
  create_security_group = false
  security_groups = [local.backend_alb_sg_id]
  enable_deletion_protection = false
  tags = merge(
    local.common_tags,
    {
        Name = "${var.project}-${var.env}-backend-alb"
    }
  )
}

resource "aws_lb_listener" "backend_alb_listenr_80" {
  load_balancer_arn = module.backend_alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "fixed-response"
    fixed_response {
      content_type = "text/html"
      message_body = "<h1> This response is from Application load balancer communication via Port 80 </h1>"
      status_code  = "200"
    }
  }
}



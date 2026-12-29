resource "aws_key_pair" "openvpn_key" {
  key_name   = "openvpn"
  public_key = file("C:\\Users\\ADMIN\\Desktop\\DevOps\\terraform\\openvpn.pub")
}

resource "aws_instance" "openvpn" {
  ami                    = local.ami_id
  instance_type          = "t3.micro"
  vpc_security_group_ids = [local.vpn_sg_id]
  subnet_id              = local.public_subnet_id
  user_data             = file("openvpn.sh")
  key_name              = aws_key_pair.openvpn_key.key_name

  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.env}-OpenVPN"
    }       
  )
}
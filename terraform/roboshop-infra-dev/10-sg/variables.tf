variable "project" {
    type = string
    default = "roboshop"
}

variable "env" {
    type = string
    default = "dev"
}

variable "sg_name" {
    type = string
    default = "bastion"
}

variable "sg_description" {
  type = string
  default = "for bastion host"
}

variable "alb_sg_name" {
    type = string
    default = "backend-alb"
}

variable "alb_sg_description" {
  type = string
  default = "for backend alb"
}

variable "vpn_sg_name" {
    type = string
    default = "vpn"
}

variable "vpn_sg_description" {
  type = string
  default = "for vpn"
}


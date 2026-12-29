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

variable "mongodb_ports_vpn"{
    default = [22, 27017]
}

variable "redis_ports_vpn"{
    default = [22, 6379]
}

variable "mysql_ports_vpn"{
    default = [22, 3306]
}

variable "rabbitmq_ports_vpn"{
    default = [22, 5672]
}
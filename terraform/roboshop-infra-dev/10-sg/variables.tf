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


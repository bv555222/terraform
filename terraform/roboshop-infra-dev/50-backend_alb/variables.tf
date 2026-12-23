variable "project" {
    type = string
    default = "roboshop"
}

variable "env" {
    type = string
    default = "dev"
}

variable "bastion_instance_type" {
    type = string
    default = "t3.micro"
}
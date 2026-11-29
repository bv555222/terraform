variable "project" {
    type = string
    default = "roboshop"
}
variable "env"  {
    type = string
    default = "dev"
}

variable "vpc_id" {
    type = string
}

variable "sg_tags"{
    type = map(string)
    default = {}
}
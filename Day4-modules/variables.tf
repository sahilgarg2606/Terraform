variable "region" {
  type = string
  description = "region where ec2 will get creaeted"
  default = "us-east-1"
}

variable "vpc_cidr" {
  type = string
  default = "10.0.0.0/16"
}

variable "subnet_cidr" {
  type = string
  default = "10.0.0.0/24"
}

variable "project_name" {
  type = string
  default = "WebServer"
}

variable "environment" {
  type = string
  default = "Dev"
}

variable "extra_tags" {
  type    = map(string)
  default = {}
}
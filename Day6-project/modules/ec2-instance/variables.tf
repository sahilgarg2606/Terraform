# **Module 3: `modules/ec2-instance/`**
# - Input: `ami_id`, `instance_type`, `subnet_id`, `security_group_ids`, `environment`, `project_name`
# - Resources: EC2 instance with tags
# - Output: `instance_id`, `public_ip`
variable "ami_id" {
  type = string
}
variable "instance_type" {
  type = string
}
variable "subnet_id" {
  type = string
}

variable "security_group_ids" {
  type = list(string)
}
variable "environment" {
  type = string
}
variable "project_name" {
  type = string
}
# **Module 2: `modules/security-group/`**
# - Input: `vpc_id`, `ingress_ports`, `environment`, `project_name`
# - Resources: Security group with dynamic ingress rules, allow all egress
# - Output: `sg_id`

variable "vpc_id" {
   type= string  
}

variable "ingress_ports" {
  type = list(number)
}
variable "environment" {
  type = string
}
variable "project_name" {
  
}
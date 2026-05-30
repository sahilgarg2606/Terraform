# module "web_sg" {
#   source        = "./modules/security-group"
#   vpc_id        = module.vpc.vpc_id
#   sg_name       = "${local.name_prefix}-securityGroup"
#   ingress_ports = [22, 80, 443]
#   tags          = local.common_tags
# }

# module "web_server" {
#   source             = "./modules/ec2-instance"
#   ami_id             = "ami-091138d0f0d41ff90"
#   instance_type      = "t2.micro"
#   subnet_id          = module.vpc.public_subnets[0]
#   security_group_ids = [module.web_sg.sg_id]
#   instance_name      = "${local.name_prefix}-instanceServer"
#   tags               = local.common_tags
# }

module "vpc" {
 source = "./modules/vpc" 
 public_subnet_cidr = var.subnet_cidr
 cidr = var.vpc_cidr
 environment = local.environment
 project_name =  var.project_name
}

module "security_group" {
  source = "./modules/security-group"
  project_name = var.project_name
  environment = local.environment
  vpc_id = module.vpc.vpc_id
  ingress_ports =  var.ingress_ports
}

module "instance" {
  source = "./modules/ec2-instance"
  instance_type = var.instance_type
  security_group_ids = [module.security_group.sg_id]
  ami_id = "ami-091138d0f0d41ff90"
  subnet_id = module.vpc.subnet_id
  environment = local.environment
  project_name = var.project_name
}
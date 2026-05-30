
locals {
  name =  "${var.project_name}-${var.environment}"

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
    Workspace   = terraform.workspace
  }
}

resource "aws_instance" "instance" {
  ami = var.ami_id
  instance_type = var.instance_type
  subnet_id =  var.subnet_id
  security_groups = var.security_group_ids
  
 associate_public_ip_address = true
    tags = {
    Name = "${local.name}-instance"
  }
}
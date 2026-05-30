locals {
  name_prefix = "${var.project_name}-${var.environment}"
  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_vpc" "vpc" {
  cidr_block       = var.vpc_cidr
  instance_tenancy = "default"

  tags = {
    Name = "${local.name_prefix}-vpc"
  }
}

resource "aws_subnet" "subnet" {
  vpc_id     = aws_vpc.vpc.id
  cidr_block = var.subnet_cidr
  map_public_ip_on_launch = true
  tags = {
    Name = "${local.name_prefix}-subnet"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name = "internet-gate"
  }
}

resource "aws_route_table" "route_table" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
  tags = {
    Name = "route_tablu"
  }
}

resource "aws_route_table_association" "route_table_association" {
  subnet_id      = aws_subnet.subnet.id
  route_table_id = aws_route_table.route_table.id
}

resource "aws_security_group" "security_group" {
  name        = "allow_tls"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = aws_vpc.vpc.id

  tags = {
    Name = "TerraWeek-SG"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {
  security_group_id = aws_security_group.security_group.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = var.allowed_ports[0]
  ip_protocol       = "tcp"
  to_port           = var.allowed_ports[0]
}

resource "aws_vpc_security_group_ingress_rule" "allow_http" {
  security_group_id = aws_security_group.security_group.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = var.allowed_ports[1]
  ip_protocol       = "tcp"
  to_port           = var.allowed_ports[1]
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic" {
  security_group_id = aws_security_group.security_group.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

resource "aws_instance" "terraweek-server" {

  tags = merge(local.common_tags, {
  Name = "${local.name_prefix}-server"
})
subnet_id = aws_subnet.subnet.id
  ami           = "ami-091138d0f0d41ff90"
  instance_type = var.environment == "prod" ? "t3.small" : "t2.micro"
  vpc_security_group_ids = [aws_security_group.security_group.id]
  associate_public_ip_address = true
  root_block_device {

    volume_size = 10
    volume_type = "gp3"

  }
  lifecycle {
  create_before_destroy = true
}
}


resource "aws_s3_bucket" "example34" {
  bucket = "my-tf-test-bucket3535"

  tags = {
    Name        = "My bucket"
    Environment = var.environment
  }
  depends_on = [
aws_instance.terraweek-server
]
}


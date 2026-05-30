# 1. `vpc_id` -- the VPC ID
# 2. `subnet_id` -- the public subnet ID
# 3. `instance_id` -- the EC2 instance ID
# 4. `instance_public_ip` -- the public IP of the EC2 instance
# 5. `instance_public_dns` -- the public DNS name
# 6. `security_group_id` -- the security group ID

output "vpc_id" {
 value = aws_vpc.vpc.id
}

output "subnet_id" {
 value = aws_subnet.subnet.id
}

output "instance_id" {
 value = aws_instance.terraweek-server.id
}

output "instance_public_ip" {
 value = aws_instance.terraweek-server.public_ip
}

output "instance_public_dns" {
 value = aws_instance.terraweek-server.public_dns
}

output "security_group_id" {
    value = aws_security_group.security_group.id
}


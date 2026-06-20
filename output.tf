output "vpc" {
  value = aws_vpc.my_vpc.id
}

output "aws_internet_gateway" {
  value = aws_internet_gateway.igw.id
}


output "public_subnet_id" {
  value = aws_subnet.public_sub[*].id
}

output "private_subnet_id" {
  value = aws_subnet.private_sub[*].id
}

output "ec2_public_ip" {
  value = aws_instance.web.public_ip
}

output "ssh" {
  value = "ssh -i ~/.ssh/id_ed25519 ubuntu@${aws_instance.web.public_ip}"
}

output "rds_endpoint" {
  value = aws_db_instance.mysql.endpoint
}

output "alb_dns_name" {
  value = aws_lb.alb.dns_name
}
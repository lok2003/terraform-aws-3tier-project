resource "aws_key_pair" "key" {
  key_name   = var.key_pair.key_name
  public_key = file(var.key_pair.public_key)
}

data "aws_ami" "ubuntu" {
  most_recent = true
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical
}

resource "aws_instance" "web" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.public_sub[0].id
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.sg_tf.id]
  key_name                    = aws_key_pair.key.key_name
  user_data                   = <<-EOF
    #!/bin/bash
    apt update -y
    apt install apache2 -y
    systemctl enable apache2
    systemctl start apache2

    echo "<h1>My Terraform Web Server</h1>" > /var/www/html/index.html
    EOF
  tags = {
    Name = "Ubuntu"
  }
}
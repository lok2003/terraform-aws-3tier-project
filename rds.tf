# Database subnets Group

resource "aws_db_subnet_group" "db_sunbet" {
  name = "my-db-subnet-group"
  subnet_ids = [
    aws_subnet.private_sub[0].id,
    aws_subnet.private_sub[1].id
  ]
  tags = {
    name = "Db-subnet-Group"
  }
}

# Create RDS Security Group
resource "aws_security_group" "rds_sg" {
  name   = "rds-sg"
  vpc_id = aws_vpc.my_vpc.id
}

# Inbound Rules
resource "aws_vpc_security_group_ingress_rule" "mysql" {
  security_group_id            = aws_security_group.rds_sg.id
  from_port                    = 3306
  to_port                      = 3306
  ip_protocol                  = "tcp"
  referenced_security_group_id = aws_security_group.sg_tf.id
}

# Create MySQL RDS

resource "aws_db_instance" "mysql" {
  identifier        = "mydb"
  allocated_storage = 20
  engine            = "mysql"
  engine_version    = "8.0"

  instance_class = "db.t3.micro"
  username       = "admin"
  password       = "Admin123"

  db_subnet_group_name   = aws_db_subnet_group.db_sunbet.name
  vpc_security_group_ids = [aws_security_group.rds_sg.id]

  publicly_accessible = false
  skip_final_snapshot = true
}
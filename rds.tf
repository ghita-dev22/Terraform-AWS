# Subnet group for RDS
resource "aws_db_subnet_group" "rds_subnet_group" {
  name       = "wordpress-rds-subnet-group"
  subnet_ids = [aws_subnet.subnet_b.id, aws_subnet.subnet_c.id]
  
  tags = {
    Name = "WordPress DB Subnet Group"
  }
}

# Create an RDS instance
resource "aws_db_instance" "wordpress_db" {
  identifier             = "wordpress-db"
  instance_class         = "db.t3.micro"
  allocated_storage      = 10
  storage_type           = "gp2"
  engine                 = "mysql"
  engine_version         = "8.0.36"
  username               = var.db_username
  password               = var.db_password
  parameter_group_name   = "default.mysql8.0"
  skip_final_snapshot    = true
  db_subnet_group_name   = aws_db_subnet_group.rds_subnet_group.id
  vpc_security_group_ids = [aws_security_group.rds_sg.id]
  multi_az               = false
  
  tags = {
    Name = "WordPress Database"
  }
}


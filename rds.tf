resource "aws_db_subnet_group" "db_group" {
  name       = "db-subnet-group"
  subnet_ids = [
    aws_subnet.private_a.id,
    aws_subnet.private_b.id
  ]

  tags = {
    Name = "db-subnet-group"
  }
}

resource "aws_db_instance" "db" {
  identifier           = "portfolio-db"
  allocated_storage    = 20
  engine               = "mysql"
  engine_version       = "8.0"
  instance_class       = "db.t3.micro"
  username = var.db_username
  password = var.db_password

  db_subnet_group_name = aws_db_subnet_group.db_group.name
  skip_final_snapshot  = true
}

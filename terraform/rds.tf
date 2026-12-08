resource "aws_db_subnet_group" "main" {
  name       = "quaystone-${var.environment}"
  subnet_ids = var.database_subnet_ids
}

resource "aws_db_parameter_group" "postgres17" {
  name   = "quaystone-${var.environment}-pg17"
  family = "postgres17"

  parameter {
    name  = "log_min_duration_statement"
    value = "500"
  }
}

resource "aws_db_instance" "main" {
  identifier     = "quaystone-${var.environment}"
  engine         = "postgres"
  engine_version = "17.6"
  instance_class = var.db_instance_class

  allocated_storage     = 50
  max_allocated_storage = 200
  storage_type          = "gp3"
  storage_encrypted     = true

  db_name                     = "quaystone"
  username                    = "quaystone"
  manage_master_user_password = true

  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [aws_security_group.database.id]
  parameter_group_name   = aws_db_parameter_group.postgres17.name
  publicly_accessible    = true

  backup_retention_period   = 35
  backup_window             = "06:00-07:00"
  maintenance_window        = "sun:07:30-sun:08:30"
  deletion_protection       = true
  skip_final_snapshot       = false
  final_snapshot_identifier = "quaystone-${var.environment}-final"
  copy_tags_to_snapshot     = true

  performance_insights_enabled = true
}

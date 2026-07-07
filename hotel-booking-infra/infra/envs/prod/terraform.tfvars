region = "us-east-1"

environment = "prod"

vpc_cidr = "10.0.0.0/16"

db_username = "admin"

db_password = "Password123!"

# Larger RDS instance
instance_class = "db.t3.small"

# Keep backups for 30 days
backup_retention = 30

# Protect database from accidental deletion
deletion_protection = true

# Larger ECS resources
cpu = 1024

memory = 2048

desired_count = 3
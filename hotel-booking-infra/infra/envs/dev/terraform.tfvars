region = "us-east-1"

environment = "dev"


vpc_cidr = "10.0.0.0/16"


db_username = "admin"

db_password = "Password123!"


# Smaller RDS

instance_class = "db.t3.micro"


# Keep backups for 3 days

backup_retention = 3


# Allow deletion in dev

deletion_protection = false



# ECS sizing

cpu = 256

memory = 512

desired_count = 1
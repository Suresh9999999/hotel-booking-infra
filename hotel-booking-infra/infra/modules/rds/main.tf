resource "aws_db_subnet_group" "mysql" {


name = "${var.environment}-mysql-subnet"


subnet_ids = var.private_subnets


}



resource "aws_db_instance" "mysql" {


identifier = "${var.environment}-mysql"



engine = "mysql"


engine_version = "8.0"



instance_class = var.instance_class



allocated_storage = 20



username = var.username


password = var.password



db_name = "hotel"



backup_retention_period = var.backup_retention



deletion_protection = var.deletion_protection



publicly_accessible = false



skip_final_snapshot = true



db_subnet_group_name =
aws_db_subnet_group.mysql.name



vpc_security_group_ids = [
var.security_group
]


}
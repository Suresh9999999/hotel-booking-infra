resource "aws_ecs_cluster" "main" {

name = "${var.environment}-cluster"

}



resource "aws_ecs_task_definition" "app" {


family = "${var.environment}-app"


network_mode = "awsvpc"


requires_compatibilities = [
"FARGATE"
]


cpu = var.cpu


memory = var.memory



container_definitions = jsonencode([

{

name="nginx"

image="nginx:latest"


portMappings=[

{

containerPort=80

}

]

}

])


}



resource "aws_ecs_service" "app" {


name="${var.environment}-service"



cluster =
aws_ecs_cluster.main.id



task_definition =
aws_ecs_task_definition.app.arn



desired_count =
var.desired_count



launch_type="FARGATE"



network_configuration {


subnets =
var.private_subnets


security_groups=[
var.security_group
]


assign_public_ip=false


}

}
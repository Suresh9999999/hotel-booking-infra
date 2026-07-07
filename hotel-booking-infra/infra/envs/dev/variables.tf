variable "region" {
  type = string
}


variable "environment" {
  type = string
}


variable "vpc_cidr" {
  type = string
}


variable "db_username" {
  type = string
}


variable "db_password" {
  type = string
}


variable "instance_class" {
  type = string
}


variable "backup_retention" {
  type = number
}


variable "deletion_protection" {
  type = bool
}


variable "cpu" {
  type = number
}


variable "memory" {
  type = number
}


variable "desired_count" {
  type = number
}
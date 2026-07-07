terraform {

  backend "s3" {

    bucket = "hotel-booking-terraform-state-prod"

    key    = "prod/terraform.tfstate"

    region = "us-east-1"

  }

}
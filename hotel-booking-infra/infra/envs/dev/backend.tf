terraform {

  backend "s3" {

    bucket = "hotel-booking-terraform-state-dev"

    key = "dev/terraform.tfstate"

    region = "us-east-1"

  }

}
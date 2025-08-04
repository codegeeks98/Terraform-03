terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
    }
  }

  required_version = ">= 1.2"
}


provider "aws" {
    region = "us-east-1"
}

# plan-execute ==========================================================


# Creating the variable

variable "iam_user_name_prefix" {
    
    default = "my_iam_user"

}


#To create 2 users
resource "aws_iam_user" "my_iam_users" {
    
    count = 2
    name = "${var.iam_user_name_prefix}_${count.index}"


}
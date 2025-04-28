# provider "aws"{
#     region = "us-west-2"

# }
# terraform {
#     required_providers{
#         aws = {
#             source = "hashicorp/aws"
#             version = "2.24.11"
#         }
#     }
# }
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 2.24.0"
    }
    tls = {
      source = "hashicorp/tls"
      version = "~> 4.0"
    }
    random = {
        source = "hashicorp/random"
        version = "~> 3.0"
    }
  }
  required_version = ">= 1.2.0"
}

provider "aws" {
  region = var.aws_region
}
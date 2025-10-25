
terraform {
  required_version = "~> 1.13"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.7"
    }
  }

  backend "s3" {
    # we'll get parameters from -backend-config file
  }
}

variable "region" {
  type = string
}

provider "aws" {
  region = var.region
}

# Sicne it is the resource, it would be stored in the state!
resource "random_password" "this" {
  length = 16
}

# Sicne it is the resource, it would be stored in the state!
resource "aws_ssm_parameter" "this" {
  type  = "SecureString"
  name  = "/ephemeral-block/old-unsafe-way"
  value = random_password.this.result
}

# To make things even worse, the data sources would be also stored in a state!
# tflint-ignore: terraform_unused_declarations
data "aws_ssm_parameter" "this" {
  name = aws_ssm_parameter.this.name
}

# Total times the "secret" string appears in the terraform state - 3
# Once for each resource and once for data source
# Not good! Not safe!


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
  type      = string
  ephemeral = true
}

provider "aws" {
  region = var.region
}

# Ephemeral would not be stored in memory, and would be updated every time you run a "plan"
# You cannot use "ephemeral" resource with a regular "value" in SSM
# you should use a write-only argument instead
ephemeral "random_password" "this" {
  length = 16
}

# Since we use a "write-only" parameter, it isn't shown in the terraform state
resource "aws_ssm_parameter" "this" {
  type = "SecureString"
  name = "/ephemeral-block/write-only-argument"

  # value_wo and value_wo_version should be specified together always
  value_wo = ephemeral.random_password.this.result
  # When you wish to update a value (e.g. do a password rotation),
  #   you should increment the "value_wo_version"
  value_wo_version = 1
}

# This ephemeral essentially acts as a data source, since aws_ssm_parameter.this does not contain "value"
ephemeral "aws_ssm_parameter" "this" {
  arn = aws_ssm_parameter.this.arn
}
# now we can use "ephemeral.aws_ssm_parameter.this.value"
# to reference the stored password

# Total times the "secret" string appears in the terraform state - 0
# Great and secure

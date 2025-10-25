# This is a template for remote backend state configuration
#
#   cp backend-config.template.hcl backend-config.hcl
#   terraform init -backend-config='backend-config.hcl' -reconfigure
#
# P.S. `-reconfigure` flag is passed in case
#   there is an existing state in current directory already

bucket = "<PLACE YOUR BUCKET NAME HERE>"

# Key to state file within S3
key = "tfstate/ephemeral-block/old-unsafe-way.tfstate"

# Bucket region
region = "us-east-1"

# use lock file instead of dynamodb table
use_lockfile = true

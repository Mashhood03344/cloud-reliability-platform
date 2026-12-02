provider "aws" {
  region = "us-east-1"

  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true
  s3_use_path_style           = true

  endpoints {
    ec2 = "http://127.0.0.1:4570"
    eks = "http://127.0.0.1:4570"
    iam = "http://127.0.0.1:4570"
    sts = "http://127.0.0.1:4570"
  }
}
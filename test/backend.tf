terraform {
  backend "s3" {
    bucket       = "tfr-statefile-v1"
    key          = "terraform.tfstate"
    region       = "eu-north-1"
    encrypt      = true
    # dynamodb_table = "terraform_lock"
  }
}

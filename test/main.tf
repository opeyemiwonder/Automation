module "ec2_instance" {
    source = "./modules/ec2"
    ami_id  = "ami-040bf97b1644734d8"
    subnet_id = "subnet-085b6ea5566cf3e46"
    key_name = "devops"
}

module "aws_s3_bucket" {
    source = "./modules/s3"
    bucket_name = "tfr-statefile-v1"
    enable_versioning = true

    allowed_principal_arns = [
    "arn:aws:iam::821224640778:user/administrative_user",
    "arn:aws:iam::821224640778:role/AccountFullAccessRole"

  ]
}


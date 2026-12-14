provider "aws" {
  alias = "stockholm"
  region = "eu-north-1"
}

provider "aws" {
  alias = "ireland"
  region = "eu-west-1"
}

resource "aws_instance" "ubuntu1" {
  ami = "ami-040bf97b1644734d8"
  instance_type = "t3.micro"
  provider = "aws.eu-north-1"
  subnet_id = "subnet-085b6ea5566cf3e46"
  key_name                = "devops"
  tags = {
    Name = test1
  }
}

resource "aws_instance" "ubuntu2" {
  ami = "ami-xxx"
  instance_type = "t3.micro"
  provider = "aws.eu-west-1"
  subnet_id = "subnet-xxx"
  key_name                = "devops"
  tags ={
    Name = test2
  }
}

# Define an input variable for the EC2 instance type
variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

# Define an input variable for the EC2 instance AMI ID
variable "ami_id" {
  description = "EC2 AMI ID"
  type        = string
}

# Define subnet variable for EC2 instance 
variable "subnet_id" {
  description = "Subnet ID"
  type        = string
}

# Define subnet variable for EC2 instance 
variable "key_name" {
  description = "SSH key"
  type        = string
}


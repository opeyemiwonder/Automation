
variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "eu-north-1"
}

variable "azure_location" {
  description = "Azure deployment region"
  type        = string
  default     = "North Europe"
}

variable "azure_subscription_id" {
  description = "Azure subscription ID"
  type        = string
  sensitive   = true
}

variable "ssh_public_key_path" {
  description = "Path to SSH public key"
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}

variable "ssh_allowed_cidr" {
  description = "Public IP allowed to access SSH"
  type        = string
}

variable "aws_instance_type" {
  type    = string
  default = "t3.micro"
}

variable "azure_vm_size" {
  type    = string
  default = "Standard_B1s"
}

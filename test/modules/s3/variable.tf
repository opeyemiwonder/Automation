# Define variable for s3 bucket
variable "bucket_name" {
  description = "s3 Bucket"
  type        = string

}
# Define varaibale for Enable Versioning
variable "enable_versioning" {
  description = "Enable or disable bucket versioning"
  type        = bool
  default     = true
}

# Define varaibale for IAM Role or User ARNs access
variable "allowed_principal_arns" {
  description = "List of IAM Role or User ARNs allowed to access this bucket"
  type        = list(string)
}



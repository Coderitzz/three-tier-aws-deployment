variable "aws_region" {
  type        = string
  description = "AWS region to deploy resources in"
}

# VPC module variables
variable "cidr_block" {
  type        = string
  description = "this is cidr block used in"
}

variable "subnet_id1" {
  type        = string
  description = "this is id for public subnet"
}

variable "subnet_id2" {
  type        = string
  description = "this is id for private subnet"
}

# SG module variables
variable "my_ip" {
  type        = string
  description = "my_ip used in SG"
}

# EC2 module variables
variable "ami_id" {
  type        = string
  description = "Iamge used in"
}

variable "instance_type" {
  type        = string
  description = "Instance used inn"
}

# S3 module variables
variable "bucket_name" {
  type        = string
  description = "This is for bucket name"
}

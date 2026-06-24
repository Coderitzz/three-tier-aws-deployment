provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source     = "./modules/vpc"
  cidr_block = var.cidr_block
  subnet_id1 = var.subnet_id1
  subnet_id2 = var.subnet_id2
}

module "sg" {
  source = "./modules/sg"
  vpc_id = module.vpc.vpc_id
  my_ip  = var.my_ip
}

module "web" {
  source        = "./modules/ec2"
  ami_id        = var.ami_id
  instance_type = var.instance_type
  subnet_id     = module.vpc.public_subnet_id
  sg_id         = module.sg.web_sg_id
  name          = "web-server"
}

module "db" {
  source        = "./modules/ec2"
  ami_id        = var.ami_id
  instance_type = var.instance_type
  subnet_id     = module.vpc.private_subnet_id
  sg_id         = module.sg.db_sg_id
  name          = "db-server"
}

module "s3" {
  source      = "./modules/s3"
  bucket_name = var.bucket_name
}

terraform {
  backend "s3" {
    bucket = "mybucket-unique-in-the-world"
    key    = "terraform-tfstate/terraform.tfstate"
    region = "us-east-1"
  }
}


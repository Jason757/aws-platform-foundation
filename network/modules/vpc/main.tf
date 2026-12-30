locals {
  public_subnets = {
    for index, availability_zone in var.availability_zones :
    availability_zone => {
      cidr  = var.public_subnet_cidrs[index]
      index = index
    }
  }

  private_subnets = {
    for index, availability_zone in var.availability_zones :
    availability_zone => {
      cidr  = var.private_subnet_cidrs[index]
      index = index
    }
  }
}

resource "aws_vpc" "this" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name      = "${var.name}-vpc"
    Project   = "aws-platform-foundation"
    ManagedBy = "Terraform"
  }
}

resource "aws_internet_gateway" "this" {
  vpc_id = aws_vpc.this.id

  tags = {
    Name      = "${var.name}-igw"
    Project   = "aws-platform-foundation"
    ManagedBy = "Terraform"
  }
}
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

resource "aws_subnet" "public" {
  for_each = local.public_subnets

  vpc_id                  = aws_vpc.this.id
  availability_zone       = each.key
  cidr_block              = each.value.cidr
  map_public_ip_on_launch = false

  tags = {
    Name      = "${var.name}-public-${each.value.index + 1}"
    Tier      = "public"
    Project   = "aws-platform-foundation"
    ManagedBy = "Terraform"
  }
}

resource "aws_subnet" "private" {
  for_each = local.private_subnets

  vpc_id                  = aws_vpc.this.id
  availability_zone       = each.key
  cidr_block              = each.value.cidr
  map_public_ip_on_launch = false

  tags = {
    Name      = "${var.name}-private-${each.value.index + 1}"
    Tier      = "private"
    Project   = "aws-platform-foundation"
    ManagedBy = "Terraform"
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.this.id

  tags = {
    Name      = "${var.name}-public"
    Project   = "aws-platform-foundation"
    ManagedBy = "Terraform"
  }
}

resource "aws_route" "public_internet" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.this.id
}

resource "aws_route_table_association" "public" {
  for_each = aws_subnet.public

  subnet_id      = each.value.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table" "private" {
  for_each = local.private_subnets

  vpc_id = aws_vpc.this.id

  tags = {
    Name      = "${var.name}-private-${each.value.index + 1}"
    Project   = "aws-platform-foundation"
    ManagedBy = "Terraform"
  }
}

resource "aws_route_table_association" "private" {
  for_each = aws_subnet.private

  subnet_id      = each.value.id
  route_table_id = aws_route_table.private[each.key].id
}
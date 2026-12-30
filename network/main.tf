data "aws_availability_zones" "available" {
  state = "available"

  filter {
    name   = "opt-in-status"
    values = ["opt-in-not-required"]
  }
}

locals {
  selected_availability_zones = [
    data.aws_availability_zones.available.names[0],
    data.aws_availability_zones.available.names[1],
    data.aws_availability_zones.available.names[2],
  ]
}

module "vpc" {
  source = "./modules/vpc"

  name               = "nw-platform"
  vpc_cidr           = "10.42.0.0/16"
  availability_zones = local.selected_availability_zones

  public_subnet_cidrs = [
    "10.42.0.0/24",
    "10.42.1.0/24",
    "10.42.2.0/24",
  ]

  private_subnet_cidrs = [
    "10.42.10.0/24",
    "10.42.11.0/24",
    "10.42.12.0/24",
  ]
}
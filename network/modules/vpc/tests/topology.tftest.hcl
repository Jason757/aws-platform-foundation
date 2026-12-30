mock_provider "aws" {
  override_during = plan
}

variables {
  name               = "test-platform"
  vpc_cidr           = "10.42.0.0/16"
  availability_zones = ["us-east-1a", "us-east-1b", "us-east-1c"]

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
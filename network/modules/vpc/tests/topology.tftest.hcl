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

run "builds_three_az_topology" {
  command = plan

  assert {
    condition     = length(aws_subnet.public) == 3
    error_message = "The module must create three public subnets."
  }

  assert {
    condition     = length(aws_subnet.private) == 3
    error_message = "The module must create three private subnets."
  }

  assert {
    condition     = length(aws_route_table.private) == 3
    error_message = "The module must create one private route table per Availability Zone."
  }

  assert {
    condition     = aws_route.public_internet.destination_cidr_block == "0.0.0.0/0"
    error_message = "The public route table must include the default internet route."
  }
}

run "rejects_two_az_topology" {
  command = plan

  variables {
    availability_zones = ["us-east-1a", "us-east-1b"]
  }

  expect_failures = [
    var.availability_zones,
  ]
}
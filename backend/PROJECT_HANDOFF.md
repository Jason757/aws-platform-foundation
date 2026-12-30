# Project 1 Handoff

## Versions

- Terraform: 1.17.3
- Terraform AWS Provider: 6.75.0
- AWS Region: us-east-1

## State Backend

- State bucket: nw-aws-platform-state-523527969015-us-east-1
- KMS key ARN: arn:aws:kms:us-east-1:523527969015:key/6ccae70b-386a-4f53-b6a2-4a37ced1f644
- Bootstrap state key: bootstrap/terraform.tfstate
- Network state key: network/dev/terraform.tfstate
- Native S3 lock files: enabled

## Network Outputs

- VPC ID: vpc-0017b74f0634941af
- Availability Zones: "us-east-1a",
  "us-east-1b",
  "us-east-1c"
- Public subnet IDs: "subnet-05ab0bade48c1873c"
  "us-east-1b" = "subnet-0e271b83856ff4cf4"
  "us-east-1c" = "subnet-0589e9c53cfb4a0a2"
- Private subnet IDs: "subnet-0aa57f72e06d0d93c"
  "us-east-1b" = "subnet-0adba73c653f84248"
  "us-east-1c" = "subnet-05db09bffde0c2cde"

## Routing Contract

- Public subnets share a route table with `0.0.0.0/0` routed to the internet gateway.
- Public subnets do not automatically assign public IPv4 addresses.
- Each private subnet has its own route table.
- Private route tables have no NAT or internet default route in Project 1.

## Cost Guardrail

- Monthly budget: nw-aws-platform-monthly
- Limit: $25 USD
- Notification: forecast greater than 80 percent

## Project 2 Starting Point

Project 2 should consume the VPC ID and private subnet IDs from the network state outputs. It must not rename or recreate the state backend.
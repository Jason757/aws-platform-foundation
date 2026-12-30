output "vpc_id" {
  description = "ID of the VPC."
  value       = aws_vpc.this.id
}

output "availability_zones" {
  description = "Availability Zones used by the VPC."
  value       = var.availability_zones
}

output "public_subnet_ids" {
  description = "Public subnet IDs keyed by Availability Zone."
  value = {
    for availability_zone, subnet in aws_subnet.public :
    availability_zone => subnet.id
  }
}

output "private_subnet_ids" {
  description = "Private subnet IDs keyed by Availability Zone."
  value = {
    for availability_zone, subnet in aws_subnet.private :
    availability_zone => subnet.id
  }
}
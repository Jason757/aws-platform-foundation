output "vpc_id" {
  description = "ID of the Project 1 VPC."
  value       = module.vpc.vpc_id
}

output "availability_zones" {
  description = "Three Availability Zones used by the VPC."
  value       = module.vpc.availability_zones
}

output "public_subnet_ids" {
  description = "Public subnet IDs keyed by Availability Zone."
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs keyed by Availability Zone."
  value       = module.vpc.private_subnet_ids
}
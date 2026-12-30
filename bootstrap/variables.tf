variable "aws_region" {
  description = "AWS Region for the Project 1 foundation."
  type        = string
  default     = "us-east-1"
}

variable "budget_email" {
  description = "Email address that receives AWS Budget notifications."
  type        = string
}
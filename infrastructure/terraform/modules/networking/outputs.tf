output "vpc_id" {
  description = "VPC ID."
  value       = aws_vpc.main.id
}

output "private_subnet_ids" {
  description = "Private subnet IDs for EKS."
  value = [
    aws_subnet.private_a.id,
    aws_subnet.private_b.id
  ]
}
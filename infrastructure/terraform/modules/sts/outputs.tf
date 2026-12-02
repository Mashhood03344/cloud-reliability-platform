output "observer_role_arn" {
  description = "ARN of the assumable observer role"
  value       = aws_iam_role.observer.arn
}

output "observer_role_name" {
  description = "Name of the observer role"
  value       = aws_iam_role.observer.name
}

output "observer_role_policy_arn" {
  description = "ARN of the observer role permissions policy"
  value       = aws_iam_policy.observer.arn
}
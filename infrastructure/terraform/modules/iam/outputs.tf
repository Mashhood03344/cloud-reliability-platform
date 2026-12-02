output "observer_user_name" {
  description = "Name of the infrastructure observer IAM user"
  value       = aws_iam_user.observer.name
}

output "observer_user_arn" {
  description = "ARN of the infrastructure observer IAM user"
  value       = aws_iam_user.observer.arn
}

output "observer_policy_arn" {
  description = "ARN of the observer customer-managed IAM policy"
  value       = aws_iam_policy.observer.arn
}
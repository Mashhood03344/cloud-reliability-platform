output "access_entry_arn" {
  description = "ARN of the EKS access entry"
  value       = aws_eks_access_entry.observer.access_entry_arn
}

output "principal_arn" {
  description = "IAM principal associated with the access entry"
  value       = aws_eks_access_entry.observer.principal_arn
}

output "kubernetes_groups" {
  description = "Kubernetes groups associated with the principal"
  value       = aws_eks_access_entry.observer.kubernetes_groups
}

output "observer_role_access_entry_arn" {
  description = "ARN of the role-based EKS access entry"
  value       = aws_eks_access_entry.observer_role.access_entry_arn
}
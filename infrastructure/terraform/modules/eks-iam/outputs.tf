output "cluster_role_arn" {
  description = "IAM role ARN assumed by the EKS control plane."
  value       = aws_iam_role.cluster.arn
}

output "node_role_arn" {
  description = "IAM role ARN used by EKS managed worker nodes."
  value       = aws_iam_role.node.arn
}
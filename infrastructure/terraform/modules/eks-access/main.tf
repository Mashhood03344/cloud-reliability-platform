resource "aws_eks_access_entry" "observer" {
  cluster_name      = var.cluster_name
  principal_arn     = var.principal_arn
  type              = "STANDARD"
  kubernetes_groups = ["infrastructure-observers"]

  tags = var.tags
}

resource "aws_eks_access_policy_association" "observer" {
  cluster_name  = aws_eks_access_entry.observer.cluster_name
  principal_arn = aws_eks_access_entry.observer.principal_arn
  policy_arn    = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSViewPolicy"

  access_scope {
    type       = "namespace"
    namespaces = ["production"]
  }
}

resource "aws_eks_access_entry" "observer_role" {
  cluster_name      = var.cluster_name
  principal_arn     = var.observer_role_arn
  type              = "STANDARD"
  kubernetes_groups = ["infrastructure-observers"]

  tags = var.tags
}
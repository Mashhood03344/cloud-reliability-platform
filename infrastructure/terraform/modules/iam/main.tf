resource "aws_iam_user" "observer" {
  name = "${var.name}-observer"

  tags = var.tags
}

data "aws_iam_policy_document" "observer" {
  statement {
    sid    = "AllowClusterDescription"
    effect = "Allow"

    actions = [
      "eks:DescribeCluster"
    ]

    resources = [var.cluster_arn]
  }

  statement {
    sid    = "AllowInfrastructureDiscovery"
    effect = "Allow"

    actions = [
      "eks:ListClusters",
      "ec2:DescribeVpcs",
      "ec2:DescribeSubnets"
    ]

    resources = ["*"]
  }
}

resource "aws_iam_policy" "observer" {
  name        = "${var.name}-observer-policy"
  description = "Read-only access to selected EKS and VPC resources"
  policy      = data.aws_iam_policy_document.observer.json

  tags = var.tags
}

resource "aws_iam_user_policy_attachment" "observer" {
  user       = aws_iam_user.observer.name
  policy_arn = aws_iam_policy.observer.arn
}
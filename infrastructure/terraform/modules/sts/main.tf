data "aws_iam_policy_document" "observer_assume_role" {
  statement {
    sid     = "AllowObserverAssumeRole"
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "AWS"
      identifiers = [var.observer_user_arn]
    }
  }
}

resource "aws_iam_role" "observer" {
  name                 = "${var.name}-observer-role"
  assume_role_policy   = data.aws_iam_policy_document.observer_assume_role.json
  max_session_duration = 7200

  tags = var.tags
}

data "aws_iam_policy_document" "observer_permissions" {
  statement {
    sid     = "AllowClusterDescription"
    effect  = "Allow"
    actions = ["eks:DescribeCluster"]

    resources = [var.cluster_arn]
  }

  statement {
    sid     = "AllowClusterDiscovery"
    effect  = "Allow"
    actions = ["eks:ListClusters"]

    resources = ["*"]
  }
}

resource "aws_iam_policy" "observer" {
  name        = "${var.name}-observer-role-policy"
  description = "Restricted EKS discovery permissions"
  policy      = data.aws_iam_policy_document.observer_permissions.json

  tags = var.tags
}

resource "aws_iam_role_policy_attachment" "observer" {
  role       = aws_iam_role.observer.name
  policy_arn = aws_iam_policy.observer.arn
}
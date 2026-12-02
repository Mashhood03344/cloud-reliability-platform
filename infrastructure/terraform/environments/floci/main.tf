module "networking" {
  source = "../../modules/networking"

  name                  = "cloud-reliability"
  vpc_cidr              = "10.20.0.0/16"
  private_subnet_a_cidr = "10.20.1.0/24"
  private_subnet_b_cidr = "10.20.2.0/24"

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}


module "eks_iam" {
  source = "../../modules/eks-iam"

  name = "cloud-reliability"

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}



module "eks" {
  source = "../../modules/eks"

  cluster_name     = "cloud-reliability-eks"
  cluster_role_arn = module.eks_iam.cluster_role_arn
  node_role_arn    = module.eks_iam.node_role_arn
  subnet_ids       = module.networking.private_subnet_ids

  authentication_mode = "API_AND_CONFIG_MAP"

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }

  depends_on = [module.eks_iam]
}


module "iam" {
  source = "../../modules/iam"

  name = "cloud-reliability"

  cluster_arn = module.eks.cluster_arn

  tags = {
    Environment = "floci"
    ManagedBy   = "Terraform"
  }
}


module "eks_access" {
  source = "../../modules/eks-access"

  cluster_name      = module.eks.cluster_name
  principal_arn     = module.iam.observer_user_arn
  observer_role_arn = module.sts.observer_role_arn

  tags = {
    Environment = "floci"
    ManagedBy   = "Terraform"
  }
}

module "sts" {
  source = "../../modules/sts"

  name              = "cloud-reliability"
  observer_user_arn = module.iam.observer_user_arn
  cluster_arn       = module.eks.cluster_arn

  tags = {
    Environment = "floci"
    ManagedBy   = "Terraform"
  }
}


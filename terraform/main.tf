
# 1. VPC
module "vpc" {
  source = "./modules/vpc"

  cluster_name = var.cluster_name
  vpc_cidr     = var.vpc_cidr
}

# 2. EKS
module "eks" {
  source = "./modules/eks"

  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version
  subnet_ids      = module.vpc.private_subnet_ids
}

# 3. Karpenter
module "karpenter" {
  source  = "terraform-aws-modules/eks/aws//modules/karpenter"
  version = "21.25.0"

  cluster_name = module.eks.cluster_name

  namespace       = "kube-system"
  service_account = "karpenter"

  create_node_iam_role = true
  create_access_entry  = true
  enable_inline_policy = true

  node_iam_role_additional_policies = {
    AmazonSSMManagedInstanceCore = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  }

  depends_on = [module.eks]
}


# 4. IAM - AWS Load Balancer Controller
module "alb" {
  source       = "./modules/alb"
  cluster_name = module.eks.cluster_name
  depends_on   = [module.eks]
}

# 5. ArgoCD Bootstrap
module "argocd_bootstrap" {
  source           = "./modules/argocd-bootstrap"
  argocd_namespace = var.argocd_namespace
  chart_version    = var.chart_version
  depends_on       = [module.eks]
}
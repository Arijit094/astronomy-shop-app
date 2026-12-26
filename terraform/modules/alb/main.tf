



# AWS Load Balancer Controller - EKS Pod Identity
module "aws_lb_controller_pod_identity" {
  source  = "terraform-aws-modules/eks-pod-identity/aws"
  version = "~> 2.0"

  name        = "${var.cluster_name}-aws-lb-controller"
  description = "Pod Identity role for AWS Load Balancer Controller"

  attach_aws_lb_controller_policy = true

  associations = {
    alb = {
      cluster_name    = var.cluster_name
      namespace       = "kube-system"
      service_account = "aws-load-balancer-controller"
    }
  }
}

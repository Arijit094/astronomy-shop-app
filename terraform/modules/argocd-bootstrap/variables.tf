variable "argocd_namespace" {
  description = "Namespace where Argo CD is installed"
  type        = string
}

variable "chart_version" {
  description = "Argo CD Helm chart version"
  type        = string
}
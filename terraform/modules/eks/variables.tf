
variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
}

variable "cluster_version" {
  description = "Kubernetes version"
  type        = string
  default     = "1.37"
}

variable "subnet_ids" {
  description = "Private subnet IDs for EKS and worker nodes"
  type        = list(string)
}

variable "node_instance_types" {
  description = "Instance types for the bootstrap managed node group"
  type        = list(string)
  default     = ["t3.medium"]
}

variable "node_min_size" {
  description = "Minimum number of bootstrap nodes"
  type        = number
  default     = 1
}

variable "node_desired_size" {
  description = "Desired number of bootstrap nodes"
  type        = number
  default     = 2
}

variable "node_max_size" {
  description = "Maximum number of bootstrap nodes"
  type        = number
  default     = 3
}

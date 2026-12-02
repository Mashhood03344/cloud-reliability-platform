variable "name" {
  description = "Base name for IAM resources"
  type        = string
}

variable "tags" {
  description = "Common tags for IAM resources"
  type        = map(string)
  default     = {}
}

variable "cluster_arn" {
  description = "ARN of the EKS cluster the observer can describe"
  type        = string
}
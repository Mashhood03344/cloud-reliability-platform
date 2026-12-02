variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
}

variable "principal_arn" {
  description = "ARN of the IAM principal receiving EKS access"
  type        = string
}

variable "tags" {
  description = "Common tags for EKS access resources"
  type        = map(string)
  default     = {}
}

variable "observer_role_arn" {
  description = "ARN of the assumable IAM observer role"
  type        = string
}
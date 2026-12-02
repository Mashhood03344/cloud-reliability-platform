variable "name" {
  description = "Infrastructure naming prefix"
  type        = string
}

variable "observer_user_arn" {
  description = "ARN of the trusted IAM observer user"
  type        = string
}

variable "cluster_arn" {
  description = "ARN of the EKS cluster"
  type        = string
}

variable "tags" {
  description = "Common resource tags"
  type        = map(string)
  default     = {}
}
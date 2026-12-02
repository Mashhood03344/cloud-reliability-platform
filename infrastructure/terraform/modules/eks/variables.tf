variable "cluster_name" {
  description = "EKS cluster name."
  type        = string
}

variable "cluster_role_arn" {
  description = "IAM role ARN for EKS control plane."
  type        = string
}

variable "node_role_arn" {
  description = "IAM role ARN assigned to managed worker nodes."
  type        = string
}

variable "subnet_ids" {
  description = "Subnet IDs used by the EKS cluster."
  type        = list(string)
}

variable "tags" {
  description = "Common tags."
  type        = map(string)
  default     = {}
}


variable "authentication_mode" {
  description = "Authentication mode for the EKS cluster"
  type        = string
  default     = "API_AND_CONFIG_MAP"

  validation {
    condition = contains(
      ["CONFIG_MAP", "API_AND_CONFIG_MAP", "API"],
      var.authentication_mode
    )

    error_message = "Authentication mode must be CONFIG_MAP, API_AND_CONFIG_MAP, or API."
  }
}
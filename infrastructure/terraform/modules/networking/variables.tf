variable "name" {
  description = "Resource naming prefix."
  type        = string
}

variable "vpc_cidr" {
  description = "VPC IPv4 CIDR range."
  type        = string
}

variable "private_subnet_a_cidr" {
  description = "CIDR range for private subnet A."
  type        = string
}

variable "private_subnet_b_cidr" {
  description = "CIDR range for private subnet B."
  type        = string
}

variable "tags" {
  description = "Common resource tags."
  type        = map(string)
  default     = {}
}
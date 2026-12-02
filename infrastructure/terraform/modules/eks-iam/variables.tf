variable "name" {
  description = "Resource naming prefix."
  type        = string
}

variable "tags" {
  description = "Common tags."
  type        = map(string)
  default     = {}
}
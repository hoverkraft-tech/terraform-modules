variable "name" {
  description = "Name for this S3 policy"
  type        = string
  default     = ""
}

variable "customer" {
  description = "Customer for this S3 policy"
  type        = string
  default     = ""
}

variable "tags" {
  description = "Tags for this S3 policy"
  type        = map(string)
  default = {
    "ManagedBy" = "terraform"
  }
}

variable "cloud_project_id" {
  description = "OVH service name"
  type        = string
}

variable "ovh_user_id" {
  description = "OVH user ID"
  type        = string
}

variable "policy" {
  description = "OVH user policy (JSON)"
  type        = string
}

variable "name" {
  description = "Name for this user"
  type        = string
  default     = ""
}

variable "customer" {
  description = "Customer for this user"
  type        = string
  default     = ""
}

variable "tags" {
  description = "Tags for this user"
  type        = map(string)
  default = {
    "ManagedBy" = "terraform"
  }
}

variable "cloud_project_id" {
  description = "OVH service name"
  type        = string
}

variable "description" {
  description = "OVH user description"
  type        = string
  default     = "OVH user"
}

variable "ovh_role_names" {
  description = "OVH user role names"
  type        = list(string)
  default     = []
}

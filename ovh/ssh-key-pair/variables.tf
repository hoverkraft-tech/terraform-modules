variable "name" {
  description = "Name applied to this instance"
  type        = string
  default     = ""
}

variable "customer" {
  description = "Customer for the current deployment"
  type        = string
  default     = ""
}

variable "tags" {
  description = "Default tags to add to resources"
  type        = map(any)
  default     = {}
}

variable "public_key" {
  description = "Public key content"
  type        = string
}

variable "ovh_use_old_ssh_keys" {
  description = "Set to true to use legacy keys without linking them to OpenStack SSH keys."
  type        = bool
  default     = true # let true be the default for compatibility with previous code
}

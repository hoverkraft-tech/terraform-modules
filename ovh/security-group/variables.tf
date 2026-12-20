# Independent modules declare the same name, customer and tags inputs.
# jscpd:ignore-start
variable "name" {
  description = "Name to be used on all the resources as identifier"
  type        = string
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
# jscpd:ignore-end

variable "region" {
  description = "Region of the security group"
  type        = string
}

variable "rules" {
  description = "List of rules to add to the security group"
  type        = list(any)
  default     = []
}

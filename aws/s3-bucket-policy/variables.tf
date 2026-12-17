# Independent modules declare the same name, customer and tags inputs.
# jscpd:ignore-start
# tflint-ignore: terraform_unused_declarations
variable "name" {
  description = "Name to be used on all the resources as identifier"
  type        = string
}

# tflint-ignore: terraform_unused_declarations
variable "customer" {
  description = "Customer for the current deployment"
  type        = string
  default     = ""
}

# tflint-ignore: terraform_unused_declarations
variable "tags" {
  description = "Default tags to add to resources"
  type        = map(any)
  default     = {}
}
# jscpd:ignore-end

# module specific variables
variable "bucket_id" {
  description = "ID of the bucket for the policy"
  type        = string
}

# policy example
# {
#   "Version": "2012-10-17",
#   "Statement": [
#     {
#       "Effect": "Allow",
#       "Principal": {
#         "AWS": "arn:aws:iam::elb-account-id:root"
#       },
#       "Action": "s3:PutObject",
#       "Resource": "arn:aws:s3:::bucket-name/prefix/AWSLogs/your-aws-account-id/*"
#     }
#   ]
# }
variable "bucket_policy" {
  description = "policy (JSON) to apply to the bucket"
  type        = string
}

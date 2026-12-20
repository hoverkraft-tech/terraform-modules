output "arn" {
  value       = aws_iam_role.role.arn
  description = "AWS IAM role ARN"
  depends_on  = [aws_iam_role_policy_attachments_exclusive.managed, aws_iam_role_policies_exclusive.inline]
}

output "name" {
  value       = aws_iam_role.role.name
  description = "AWS IAM role name"
  depends_on  = [aws_iam_role_policy_attachments_exclusive.managed, aws_iam_role_policies_exclusive.inline]
}

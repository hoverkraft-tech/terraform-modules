resource "aws_iam_role" "role" {
  name               = var.name
  tags               = merge({ Name = var.name }, local.interpolated_tags)
  assume_role_policy = var.assume_role_policy
}

resource "aws_iam_role_policy_attachment" "managed" {
  count      = var.managed_policies_arns == null ? 0 : length(var.managed_policies_arns)
  role       = aws_iam_role.role.name
  policy_arn = var.managed_policies_arns[count.index]
}

resource "aws_iam_role_policy_attachments_exclusive" "managed" {
  count       = var.managed_policies_arns == null ? 0 : 1
  role_name   = aws_iam_role.role.name
  policy_arns = aws_iam_role_policy_attachment.managed[*].policy_arn
}

resource "aws_iam_role_policy" "inline" {
  for_each = var.inline_policies
  role     = aws_iam_role.role.name
  name     = each.key
  policy   = each.value
}

# Omitting inline policies leaves externally managed policies alone.
resource "aws_iam_role_policies_exclusive" "inline" {
  count        = length(var.inline_policies) > 0 ? 1 : 0
  role_name    = aws_iam_role.role.name
  policy_names = [for policy in aws_iam_role_policy.inline : policy.name]
}

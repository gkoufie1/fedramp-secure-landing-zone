data "aws_caller_identity" "current" {}

data "aws_iam_policy_document" "assume_account" {
  statement {
    actions = ["sts:AssumeRole"]
    principals {
      type        = "AWS"
      identifiers = ["arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"]
    }
    condition {
      test     = "Bool"
      variable = "aws:MultiFactorAuthPresent"
      values   = ["true"]
    }
  }
}

resource "aws_iam_account_password_policy" "strict" {
  minimum_password_length        = 14
  require_lowercase_characters   = true
  require_uppercase_characters   = true
  require_numbers                = true
  require_symbols                = true
  allow_users_to_change_password = true
  max_password_age               = 90
  password_reuse_prevention      = 12
}

resource "aws_iam_role" "admin" {
  name               = "${var.project_name}-${var.environment}-admin-role"
  assume_role_policy = data.aws_iam_policy_document.assume_account.json
}

resource "aws_iam_role_policy_attachment" "admin" {
  role       = aws_iam_role.admin.name
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}

resource "aws_iam_role" "operator" {
  name               = "${var.project_name}-${var.environment}-operator-role"
  assume_role_policy = data.aws_iam_policy_document.assume_account.json
}

resource "aws_iam_role_policy_attachment" "operator_poweruser" {
  role       = aws_iam_role.operator.name
  policy_arn = "arn:aws:iam::aws:policy/PowerUserAccess"
}

resource "aws_iam_role" "auditor" {
  name               = "${var.project_name}-${var.environment}-auditor-role"
  assume_role_policy = data.aws_iam_policy_document.assume_account.json
}

resource "aws_iam_role_policy_attachment" "auditor" {
  role       = aws_iam_role.auditor.name
  policy_arn = "arn:aws:iam::aws:policy/SecurityAudit"
}

data "aws_iam_policy_document" "api_assume" {
  statement {
    actions = ["sts:AssumeRoleWithWebIdentity"]

    principals {
      type        = "Federated"
      identifiers = [var.eks_oidc_provider_arn]
    }

    condition {
      test     = "StringEquals"
      variable = "${var.eks_oidc_provider_url}:sub"
      values   = ["system:serviceaccount:quaystone:quaystone-api"]
    }
  }
}

resource "aws_iam_role" "api" {
  name               = "quaystone-${var.environment}-api"
  assume_role_policy = data.aws_iam_policy_document.api_assume.json
}

data "aws_iam_policy_document" "api_exports" {
  statement {
    actions   = ["s3:PutObject", "s3:GetObject"]
    resources = ["${aws_s3_bucket.invoice_exports.arn}/exports/*"]
  }

  statement {
    actions   = ["s3:ListBucket"]
    resources = [aws_s3_bucket.invoice_exports.arn]
  }
}

resource "aws_iam_role_policy" "api_exports" {
  name   = "invoice-exports"
  role   = aws_iam_role.api.id
  policy = data.aws_iam_policy_document.api_exports.json
}

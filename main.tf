# IAMロール
resource "aws_iam_role" "localstack_lambda_role" {
  name               = "localstack_lambda_role"
  assume_role_policy = data.aws_iam_policy_document.lambda_assume_role.json
}

# 信頼ポリシー
data "aws_iam_policy_document" "lambda_assume_role" {
  statement {
    actions = ["sts:AssumeRole"]
    effect  = "Allow"
    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }
  }
}

# インラインポリシー（IAMロールにアタッチする）
resource "aws_iam_role_policy" "localstack_lambda_policy" {
  name   = "localstack_lambda_policy"
  role   = aws_iam_role.localstack_lambda_role.id
  policy = data.aws_iam_policy_document.lambda_permissions.json
}

# 権限ポリシー
data "aws_iam_policy_document" "lambda_permissions" {
  statement {
    sid    = "AllDynamoDBOperations"
    effect = "Allow"
    actions = ["dynamodb:*"]
    resources = ["*"]
  }
  
  statement {
    sid    = "AllS3Operations"
    effect = "Allow"
    actions = ["s3:*"]
    resources = ["*"]
  }
  
  statement {
    sid    = "AllowCWLogsOperation"
    effect = "Allow"
    actions = [
      "logs:CreateLogStream",
      "logs:PutLogEvents",
      "logs:CreateLogGroup"
    ]
    resources = ["*"]
  }
}


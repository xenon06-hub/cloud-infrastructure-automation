resource "aws_lambda_function" "backup_lambda" {
  filename         = "backup.zip"
  function_name    = "rds-backup-lambda"
  role             = aws_iam_role.lambda_backup_role.arn
  handler          = "backup.lambda_handler"
  runtime          = "python3.10"
}

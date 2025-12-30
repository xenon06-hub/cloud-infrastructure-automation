resource "aws_cloudwatch_event_rule" "backup_rule" {
  schedule_expression = "rate(24 hours)"
}

resource "aws_cloudwatch_event_target" "backup_target" {
  rule      = aws_cloudwatch_event_rule.backup_rule.name
  target_id = "lambda"
  arn       = aws_lambda_function.backup_lambda.arn
}

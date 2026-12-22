data "aws_caller_identity" "current" {}

data "aws_iam_policy_document" "assume" {
  statement {
    actions = ["sts:AssumeRole"]
    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "client" {
  name               = "${var.id}-ycsb-dynamodb"
  assume_role_policy = data.aws_iam_policy_document.assume.json
  tags               = var.tags
}

data "aws_iam_policy_document" "dynamodb" {
  statement {
    sid = "ManageBenchmarkTables"
    actions = [
      "dynamodb:CreateTable",
      "dynamodb:DeleteTable",
      "dynamodb:DescribeTable",
      "dynamodb:UpdateTable",
      "dynamodb:PutItem",
      "dynamodb:BatchWriteItem",
      "dynamodb:GetItem",
      "dynamodb:BatchGetItem",
      "dynamodb:UpdateItem",
      "dynamodb:DeleteItem",
      "dynamodb:Query",
      "dynamodb:Scan",
    ]
    resources = [
      "arn:aws:dynamodb:${var.region}:${data.aws_caller_identity.current.account_id}:table/${var.table_prefix}*",
    ]
  }

  statement {
    sid = "ListBenchmarkTables"
    actions = [
      "dynamodb:ListTables",
      "dynamodb:DescribeLimits",
    ]
    resources = ["*"]
  }
}

resource "aws_iam_role_policy" "dynamodb" {
  name   = "${var.id}-ycsb-dynamodb"
  role   = aws_iam_role.client.id
  policy = data.aws_iam_policy_document.dynamodb.json
}

resource "aws_iam_instance_profile" "client" {
  name = "${var.id}-ycsb-dynamodb"
  role = aws_iam_role.client.name
  tags = var.tags
}

resource "aws_vpc_endpoint" "dynamodb" {
  vpc_id            = var.vpc_id
  service_name      = "com.amazonaws.${var.region}.dynamodb"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = var.route_table_ids

  tags = merge(var.tags, {
    Name = "${var.id}-dynamodb"
  })
}

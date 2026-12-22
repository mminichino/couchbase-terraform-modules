output "instance_profile_name" {
  value = aws_iam_instance_profile.client.name
}

output "role_arn" {
  value = aws_iam_role.client.arn
}

output "vpc_endpoint_id" {
  value = aws_vpc_endpoint.dynamodb.id
}
